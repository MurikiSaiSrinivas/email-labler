FROM n8nio/n8n:latest

# become root to copy + set permissions
USER root

# copy seed + give ownership to the node user
COPY --chown=node:node workflows /seed/workflows
COPY --chown=node:node seed-and-start.sh /seed-and-start.sh

# make the script executable
RUN chmod +x /seed-and-start.sh

# drop back to the non-root user used by n8n
USER node

# run our importer on boot
ENTRYPOINT ["/bin/bash", "/seed-and-start.sh"]
