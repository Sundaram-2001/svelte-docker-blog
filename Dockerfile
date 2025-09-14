#the base image 
FROM node:22-alpine


#setting the working directory
WORKDIR /app

#copy the packagejson file

#copying the dependencies file and installing them
COPY package*.json ./

RUN npm install

#copy rest of the components
COPY . .

# Expose the dev server port
EXPOSE 5173

# Run dev server
CMD ["npm", "run", "dev", "--", "--host", "0.0.0.0"]