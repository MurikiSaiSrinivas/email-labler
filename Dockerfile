FROM n8nio/n8n:latest

# copy workflows and seed script
COPY workflows /seed/workflows
COPY seed-and-start.sh /seed-and-start.sh

# make sure script is executable
RUN chmod +x /seed-and-start.sh

# run our script (which imports then starts n8n)
ENTRYPOINT ["/bin/bash", "/seed-and-start.sh"]
