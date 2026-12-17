#FROM where we specify the base image python here as a base image for runtime 
FROM python: 3.8-slim 

#Set the working directory in the container 
WORKDIR /app

#Copy the current directory contents into the container at /app
COPy . /app

#install any packages specified in requirements.txt
RUN pip install --no-cache-dir -r requirements.txt 

# Make port 5000 available to the world outside this container
EXPOSE 5000

#Define environemnt variable 
ENV FLASK_APP-app.py

#Run the Flask App 
CMD [
    "flask", "run", "--host=0.0.0.0"
]