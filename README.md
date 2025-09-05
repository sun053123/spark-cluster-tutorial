# Spark Cluster with Docker Compose

This repository contains the necessary files to set up a Spark cluster using Docker Compose with the `bitnami/spark:3.5.1` image.

## Prerequisites

- Docker
- Docker Compose

## Setup

1. **Clone the repository:**
   ```sh
   git clone <repository-url>
   cd <repository-directory>
   ```

2. **Start Docker Compose:**
   Ensure Docker is running on your system. Navigate to the directory containing the `docker-compose.yaml` file and run the following command to start the services:
   ```sh
   docker-compose up -d
   ```

3. **Verify the Services:**
   Check the status of the services using the following command:
   ```sh
   docker-compose ps
   ```
   You should see the `spark-master` and `spark-worker` services listed and running.

4. **Access the Spark Master Web UI:**
   Open a web browser and navigate to `http://localhost:8080` to access the Spark Master Web UI.

5. **Submit Spark Jobs:**
   You can submit Spark jobs to the cluster using the `spark-submit` command. For example:
   ```sh
   docker exec -it spark-master /opt/bitnami/spark/bin/spark-submit --master spark://spark-master:7077 /path/to/your/spark-job.py
   ```

## Execute a File in Spark

To execute a file in Spark, follow these steps:

1. **Place your Spark job file (e.g., `your-spark-job.py`) in the repository directory.**

2. **Submit the Spark job using the `spark-submit` command:**
   ```sh
   docker exec -it spark-master /opt/bitnami/spark/bin/spark-submit --master spark://spark-master:7077 /path/to/your-spark-job.py
   ```

## Files

- `dockerFile`: Dockerfile to build the Spark image.
- `docker-compose.yaml`: Docker Compose file to set up the Spark cluster.
- `entrypoint.sh`: Entrypoint script to start the Spark services.
- `spark-defaults.conf`: Spark configuration file.
- `requirement.txt`: Python dependencies for the Spark cluster.

## Troubleshooting

- If you encounter issues with starting the services, ensure Docker is running and you have the necessary permissions.
- Check the logs of the services using the following command:
  ```sh
  docker-compose logs
  ```

## License

This project is licensed under the MIT License.
