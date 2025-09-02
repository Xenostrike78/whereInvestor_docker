# Base image
FROM ubuntu

# Install Python
# RUN apt-get update -y && apt-get install python3 python3-pip && apt-get clean
RUN apt-get update -y && apt-get install -y python3 python3-pip


# WORKING DIR
WORKDIR /whereInvestor

# COPY REQUIREEMNT
COPY requirements.txt .

RUN pip3 install --no-cache-dir --break-system-packages -r requirements.txt

# COPY PROJECT FILE
COPY . .

# EXPOSE PORT : hey my application insde the container will listen on port 8000
EXPOSE 8000 

# RUN DJANGO SERVER
CMD ["python3","whereinvestor/manage.py","runserver","0.0.0.0:8000"]
