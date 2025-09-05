FROM bitnami/spark:3.5.1

# Install python deps
# Corrected file name and destination
COPY requirement.txt /opt/bitnami/spark/  
RUN pip3 install -r /opt/bitnami/spark/requirement.txt
# Corrected file path
COPY spark-defaults.conf /opt/bitnami/spark/conf/spark-defaults.conf  
# Ensure entrypoint.sh is copied
COPY entrypoint.sh /opt/bitnami/spark/  

ENTRYPOINT ["/opt/bitnami/spark/entrypoint.sh"]
