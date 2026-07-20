#!/bin/bash
set -e

mkdir -p /root/.hermes

if [ -n "$HERMES_TELEGRAM_TOKEN" ]; then
    hermes config set telegram.token "$HERMES_TELEGRAM_TOKEN"
fi

if [ -n "$HERMES_PROVIDER" ]; then
    hermes config set provider "$HERMES_PROVIDER"
fi

if [ -n "$HERMES_API_KEY" ]; then
    hermes config set api_key "$HERMES_API_KEY"
fi

if [ -n "$HERMES_MODEL" ]; then
    hermes config set model "$HERMES_MODEL"
fi

exec hermes gateway start
