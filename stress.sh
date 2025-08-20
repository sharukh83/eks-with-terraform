#!/bin/bash

# Number of concurrent curl requests
CONCURRENCY=10

# Memory load in MB (per cycle)
MEMORY_LOAD_MB=200

# Duration in seconds to run the test
DURATION=1800

echo "⏳ Starting stress test on http://localhost:8080"
echo "⚙️  Sending $CONCURRENCY concurrent requests"
echo "��� Simulating ~$MEMORY_LOAD_MB MB memory load per cycle"
echo "⏲️  Duration: $DURATION seconds"

# Simulate memory usage
simulate_memory_load() {
  echo "Allocating ~$MEMORY_LOAD_MB MB in memory..."
  python3 -c "a=['x'*1024*1024]*$MEMORY_LOAD_MB; import time; time.sleep($DURATION)"
}

# Send concurrent HTTP requests in background
generate_http_load() {
  for ((i=0; i<$CONCURRENCY; i++)); do
    while true; do
      curl -s http://localhost:8080 > /dev/null
    done &
  done
}

# Run both in parallel
simulate_memory_load &
generate_http_load

# Wait for test duration
sleep $DURATION

# Cleanup background jobs
echo "��� Cleaning up..."
pkill -P $$

echo "✅ Stress test complete."

