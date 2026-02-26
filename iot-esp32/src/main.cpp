#include <Arduino.h>
#include <WiFi.h>
#include <HTTPClient.h>
#include <ESP32Servo.h>
#include <ArduinoJson.h>

#define TRIG1 14
#define ECHO1 26

#define TRIG2 5
#define ECHO2 17

#define SERVO_PIN 33
#define LED_RED 32
#define LED_GREEN 25

const char* WIFI_SSID = "MyPublicWiFi";
const char* WIFI_PASS = "12345678";
const char* SERVER    = "http://192.168.5.1:5000";

Servo gate;
int servoAngle = 0;

float readDistanceCm(int trig, int echo) {
  digitalWrite(trig, LOW);
  delayMicroseconds(2);
  digitalWrite(trig, HIGH);
  delayMicroseconds(10);
  digitalWrite(trig, LOW);

  long duration = pulseIn(echo, HIGH, 30000); // timeout 30ms
  if (duration == 0) return -1;

  return duration * 0.0343f / 2.0f;
}

int fetchCommandOpen() {
  HTTPClient http;
  String url = String(SERVER) + "/command";
  http.begin(url);
  http.setTimeout(2000);

  int code = http.GET();
  Serial.print("GET /command code=");
  Serial.println(code);

  if (code != 200) {
    http.end();
    return -1;
  }

  String payload = http.getString();
  http.end();

  Serial.print("GET /command payload: ");
  Serial.println(payload);

  StaticJsonDocument<64> doc;
  DeserializationError err = deserializeJson(doc, payload);
  if (err) {
    Serial.print("JSON parse error: ");
    Serial.println(err.c_str());
    return -1;
  }

  int open = doc["open"] | 0;
  return (open == 1) ? 1 : 0;
}

void sendTelemetry(int spotId, float distanceCm, bool occupied, int angle) {
  HTTPClient http;
  String url = String(SERVER) + "/telemetry";
  http.begin(url);
  http.addHeader("Content-Type", "application/json");
  http.setTimeout(2000);

  String body = "{";
  body += "\"spotId\":" + String(spotId) + ",";
  body += "\"distanceCm\":" + String(distanceCm, 1) + ",";
  body += "\"occupied\":" + String(occupied ? "true" : "false") + ",";
  body += "\"servoAngle\":" + String(angle) + ",";
  body += "\"ts\":" + String(millis());
  body += "}";

  int code = http.POST(body);
  String resp = http.getString();
  http.end();

  Serial.print("POST /telemetry spotId=");
  Serial.print(spotId);
  Serial.print(" code=");
  Serial.print(code);
  Serial.print(" body=");
  Serial.println(body);

  if (code != 200) {
    Serial.print("POST /telemetry resp=");
    Serial.println(resp);
  }
}

void ensureWiFi() {
  if (WiFi.status() == WL_CONNECTED) return;

  Serial.println("⚠️ WiFi disconnected. Reconnecting...");
  WiFi.disconnect();
  WiFi.begin(WIFI_SSID, WIFI_PASS);

  unsigned long start = millis();
  while (WiFi.status() != WL_CONNECTED && millis() - start < 8000) {
    delay(500);
    Serial.print(".");
  }
  Serial.println();

  if (WiFi.status() == WL_CONNECTED) {
    Serial.println("WiFi reconnected!");
    Serial.print("ESP IP: ");
    Serial.println(WiFi.localIP());
  } else {
    Serial.println("WiFi reconnect failed!");
  }
}

void setup() {
  Serial.begin(115200);
  delay(500);

  pinMode(LED_RED, OUTPUT);
  pinMode(LED_GREEN, OUTPUT);
  digitalWrite(LED_RED, LOW);
  digitalWrite(LED_GREEN, HIGH);

  pinMode(TRIG1, OUTPUT);
  pinMode(ECHO1, INPUT);
  pinMode(TRIG2, OUTPUT);
  pinMode(ECHO2, INPUT);

  gate.attach(SERVO_PIN);
  gate.write(0);

  WiFi.mode(WIFI_STA);
  WiFi.begin(WIFI_SSID, WIFI_PASS);

  Serial.print("Conectare WiFi");
  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }
  Serial.println("\nWiFi conectat!");
  Serial.print("ESP IP: ");
  Serial.println(WiFi.localIP());
}

void loop() {
  ensureWiFi();

  float d1 = readDistanceCm(TRIG1, ECHO1);
  delay(60);
  float d2 = readDistanceCm(TRIG2, ECHO2);

  bool occupied1 = (d1 > 0 && d1 < 15.0f);
  bool occupied2 = (d2 > 0 && d2 < 15.0f);

  // comandă servo-motor
  int cmd = fetchCommandOpen(); // 1=open, 0=close, -1=fail
  Serial.print("CMD = ");
  Serial.println(cmd);

  if (cmd == 1) servoAngle = 90;
  else if (cmd == 0) servoAngle = 0;

  gate.write(servoAngle);
  Serial.print("Set servoAngle = ");
  Serial.println(servoAngle);

  // LED-uri: roșu dacă oricare loc e ocupat sau servo e deschis
  if (occupied1 || occupied2 || servoAngle > 0) {
    digitalWrite(LED_GREEN, LOW);
    digitalWrite(LED_RED, HIGH);
  } else {
    digitalWrite(LED_GREEN, HIGH);
    digitalWrite(LED_RED, LOW);
  }

  sendTelemetry(1, d1, occupied1, servoAngle);
  sendTelemetry(2, d2, occupied2, servoAngle);

  Serial.print("Spot1 d=");
  Serial.print(d1);
  Serial.print("cm occ=");
  Serial.print(occupied1);

  Serial.print(" | Spot2 d=");
  Serial.print(d2);
  Serial.print("cm occ=");
  Serial.print(occupied2);

  Serial.println("\n--------------------------------------------------");

  delay(1000);
}
