FROM python:3.14-alpine

ENV GARTH_TOKEN=unset
EXPOSE 40238

RUN pip install garth-mcp-server==0.0.10 mcp-proxy==0.11.0
RUN addgroup -S mcpproxy && adduser -S mcpproxy -G mcpproxy

USER mcpproxy

COPY run.sh /opt

CMD ["/opt/run.sh"]
