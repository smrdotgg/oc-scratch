curl \
  -L "https://github.com/anomalyco/opencode/releases/latest/download/opencode-linux-x64.tar.gz"\
  -o "opencode-linux-x64.tar.gz";

tar -xzf "opencode-linux-x64.tar.gz"

docker build -t opencode-scratch-test . 
docker run --rm -it opencode-scratch-test
