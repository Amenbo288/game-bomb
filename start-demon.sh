#!/usr/bin/env bash
set -e

GODOT_BIN="$HOME/.local/bin/godot"
MCP_DIR="$HOME/proyectos/godot/godot-mcp"
PROJECT_DIR="$HOME/proyectos/godot/game-bomb"

echo "Abriendo Godot editor..."
"$GODOT_BIN" --editor --path "$PROJECT_DIR" &
GODOT_PID=$!
echo "Godot PID: $GODOT_PID"

sleep 2

echo "Iniciando godot-mcp server (daemon)..."
node "$MCP_DIR/build/index.js" &
MCP_PID=$!
echo "$MCP_PID" > "$MCP_DIR/mcp.pid"

echo ""
echo "Godot: $GODOT_PID (editor visible)"
echo "MCP:   $MCP_PID (daemon, PID guardado en $MCP_DIR/mcp.pid)"
echo ""
echo "Para detener: ./stop-demon.sh"
