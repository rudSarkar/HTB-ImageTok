# Use an official Ubuntu base image
FROM ubuntu:20.04

# Avoid interactive prompts during package install
ENV DEBIAN_FRONTEND=noninteractive

# Install Python 2, Python 3, PHP, and other dependencies
RUN apt-get update && \
    apt-get install -y python2 python2-dev python3 python3-pip php php-cli php-xml php-soap wget curl git && \
    ln -s /usr/bin/python2 /usr/bin/python && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Install pip for Python 2
RUN curl https://bootstrap.pypa.io/pip/2.7/get-pip.py -o get-pip.py && python2 get-pip.py && rm get-pip.py

# Set the working directory
WORKDIR /app

# Copy the Gopherus folder and exploit.py into the container
COPY Gopherus/ /app/Gopherus/
COPY exploit.py /app/
COPY test.png /app/

# Make install.sh executable
RUN chmod +x /app/Gopherus/install.sh


# Run install.sh with Python 2 and ensure /usr/local/bin is in PATH
RUN python2 -m pip install argparse
RUN python2 -m pip install requests
RUN chmod +x /app/Gopherus/gopherus.py && ln -sf /app/Gopherus/gopherus.py /usr/local/bin/gopherus

ENV PATH="/usr/local/bin:${PATH}"

# Install Python dependencies
COPY requirements.txt /app/
RUN pip3 install -r requirements.txt

# Set python3 as the default python
RUN ln -sf /usr/bin/python3 /usr/bin/python

# Set the entrypoint to run exploit.py with python3, so arguments are appended
ENTRYPOINT ["python3", "/app/exploit.py"]
