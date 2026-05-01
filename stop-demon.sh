#!/usr/bin/env bash

MCP_DIR="$HOME/proyectos/godot/godot-mcp"

echo "Deteniendo MCP..."
if [ -f "$MCP_DIR/mcp.pid" ]; then
	kill $(cat "$MCP_DIR/mcp.pid") 2>/dev/null && echo "MCP detenido" || echo "MCP no estaba corriendo"
	rm -f "$MCP_DIR/mcp.pid"
else
	pkill -f "godot-mcp.*build/index.js" 2>/dev/null && echo "MCP detenido" || echo "MCP no estaba corriendo"
fi

echo "Deteniendo Godot..."
pkill -f "godot.*game-bomb" 2>/dev/null && echo "Godot detenido" || echo "Godot no estaba corriendo"
echo "Listo."
