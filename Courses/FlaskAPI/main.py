from flask import Flask, request  # Import the Flask class and the request module
from flask_restful import Api, Resource, reqparse, abort  # Import necessary classes and modules

app = Flask(__name__)  # Create a Flask web application instance
api = Api(app)  # Create an Api instance and associate it with the Flask app

names = {"jithendra": {"age": 22, "gender": "male"},  # Dictionary with sample data
         "kedhar": {"age": 25, "gender": "male"}}

class HelloWorld(Resource):  # Define a resource class named HelloWorld
    def get(self, name):  # Define a method to handle HTTP GET requests for this resource
        return names[name]  # Return data associated with the specified name

    def post(self):  # Define a method to handle HTTP POST requests for this resource
        return {"data": "Posted"}  # Return a simple response for POST requests

video_put_args = reqparse.RequestParser()  # Create a request parser for video data
video_put_args.add_argument("name", type=str, help="Name of the video")  # Add argument for video name
video_put_args.add_argument("views", type=int, help="views of the video")  # Add argument for video views
video_put_args.add_argument("likes", type=int, help="likes of the video", required=True)  # Add required argument for video likes

videos = {}  # Dictionary to store video data

def abort_if_video_id_doesnt_exist(video_id):  # Function to abort if video ID doesn't exist
    if video_id not in videos:  # Check if video ID is not in the videos dictionary
        abort(404, message="video_id is not valid")  # Abort with a 404 error if video ID is not valid

def abort_if_video_exist(video_id):  # Function to abort if video ID already exists
    if video_id in videos:  # Check if video ID is already in the videos dictionary
        abort(409, message="video already exists with that ID")  # Abort with a 409 error if video ID already exists

class Video(Resource):  # Define a resource class named Video
    def get(self, video_id):  # Define a method to handle HTTP GET requests for video details
        abort_if_video_id_doesnt_exist(video_id)  # Abort if video ID doesn't exist
        return videos[video_id]  # Return details of the specified video ID

    def post(self, video_id):  # Define a method to handle HTTP POST requests for creating a new video
        abort_if_video_exist(video_id)  # Abort if video ID already exists
        args = video_put_args.parse_args()  # Parse the arguments from the request
        videos[video_id] = args  # Store video details in the videos dictionary
        return videos[video_id], 201  # Return the created video details with a 201 status code

    def delete(self, video_id):  # Define a method to handle HTTP DELETE requests for deleting a video
        abort_if_video_id_doesnt_exist(video_id)  # Abort if video ID doesn't exist
        del videos[video_id]  # Delete the specified video ID from the videos dictionary
        return '', 204  # Return an empty response with a 204 status code

# Add resource endpoints to the Flask-RESTful API
api.add_resource(HelloWorld, "/helloworld/<string:name>")  # HelloWorld resource with name parameter
api.add_resource(Video, "/video/<int:video_id>")  # Video resource with video_id parameter

if __name__ == '__main__':
    app.run(debug=True)  # Run the Flask application in debug mode
