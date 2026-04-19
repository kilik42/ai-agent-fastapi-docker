# docker file for deploying AI agent
# declare base image
FROM python:latest  

#docker build -f Dockerfile -t ai-agent .  or pyapp .  this is my image name
#docker build -f Dockerfile -t pyapp . this is how we can build our docker image with name pyapp

# this dockerfile sets up an environment to run our AI agent using FastAPI and Uvicorn
# docker run -p 8000:8000 ai-agent   this is how we can run our container and map port 8000 on host to port 8000 in container
# docker run -it pyapp   this is how we can run our container in interactive mode

# docker build -f Dockerfile -t apostle4567/ai-agent:latest .  this is how we can build our docker image with name ai-agent on docker hub
#docker tag apostle4567/ai-agent:latest aiapostle4567/ai-agent:latest
# docker tag apostle4567/ai-agent:latest aiapostle4567/ai-agent:latest
# this is the one that worked...docker push aiapostle4567/ai-agent:latest

# next time..
# docker build -t aiapostle4567/ai-agent:latest .
# docker push aiapostle4567/ai-agent:latest

# run it from any where...docker run -p 8000:8000 aiapostle4567/ai-agent:latest


#docker push apostle4567/ai-agent:latest  this is how we can push our docker image to docker hub

# set work directory we do this so that all subsequent commands are run in /app . /app is where our application code will live inside the container
WORKDIR /app

# copy requirements file to the container
COPY requirements.txt .

# install dependencies 
RUN pip install --no-cache-dir -r requirements.txt

# copy app code to the container
COPY . .

# expose port
EXPOSE 8000

# command to run the app
#docker run -p 8080:8000 ai-agent
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
#docker run -p 8080:8000 aiapostle4567/ai-agent:latest

# to access the docs of our fastapi app
# with fastapi running in docker we can access the docs at 
#http://localhost:8080/docs
#docker images


#docker build -t aiapostle4567/ai-agent:latest .