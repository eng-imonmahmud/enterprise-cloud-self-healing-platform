#!/bin/bash
# stress_test.sh
# This script artificially spikes the CPU utilization to trigger the CloudWatch alarm.
# Usage: ./stress_test.sh

echo "Starting CPU stress test..."
echo "This will consume maximum CPU resources for 5 minutes."

# Run stress-ng with 4 CPU workers for 300 seconds
stress-ng --cpu 4 --timeout 300s --metrics-brief

echo "Stress test completed."
