#!/bin/sh

mcp-proxy --host 0.0.0.0 --port 40238 --env GARTH_TOKEN $GARTH_TOKEN -- garth-mcp-server
