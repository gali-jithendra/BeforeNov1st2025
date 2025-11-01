import requests  # Import the requests module for making HTTP requests

BASE = "http://127.0.0.1:5000/"  # Define the base URL for the API

data = [
    {"likes": 78, "name": "joe", "views": 100000},  # Sample video data
    {"likes": 10000, "name": "jithendra", "views": 800000},  # Sample video data
    {"likes": 10, "name": "vdeo making", "views": 2000}  # Sample video data
]

# Loop through the video data and make POST requests to create videos
# for i in range(len(data)):
#     response = requests.post(BASE + "video/" + str(i), data[i])  # Make a POST request to create a video
#     print(response)  # Print the response JSON

# # input()  # Wait for user input

# # response = requests.delete(BASE + "video/0")  # Make a DELETE request to delete a video
# # print(response)  # Print the response status code

# input()  # Wait for user input

# response = requests.get(BASE + "video/2")  # Make a GET request to retrieve details of a video
# print(response.json())  # Print the response JSON



response = requests.patch(BASE + "video/2", {'views':28})  # Make a GET request to retrieve details of a video
print(response.json())  # Print the response JSON
