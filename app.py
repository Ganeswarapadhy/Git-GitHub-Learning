from flask import Flask

app = Flask(__name__)

@app.route('/')
def hello_world():
    return 'Hello, World! This is my Test Application.'

if __name__ == '__main__':
    # host='0.0.0.0' makes the server publicly available on your network
    # port=5000 sets the specific port address
    app.run(host='0.0.0.0', port=5000, debug=True)