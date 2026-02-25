#!/bin/bash
# Start all three workshop example servers in parallel

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Starting workshop example servers..."
echo ""

cd "$SCRIPT_DIR/examples/00-guardrails" && PORT=4111 npx mastra dev &
PID1=$!
echo "  00-guardrails        → http://localhost:4111  (PID: $PID1)"

cd "$SCRIPT_DIR/examples/01-beyond-guardrails" && PORT=4112 npx mastra dev &
PID2=$!
echo "  01-beyond-guardrails → http://localhost:4112  (PID: $PID2)"

cd "$SCRIPT_DIR/examples/02-enterprise-pipeline" && PORT=4113 npx mastra dev &
PID3=$!
echo "  02-enterprise-pipeline → http://localhost:4113  (PID: $PID3)"

echo ""
echo "All servers starting. Press Ctrl+C to stop all."

# Clean up on exit
trap "kill $PID1 $PID2 $PID3 2>/dev/null; exit" INT TERM
wait
