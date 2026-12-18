# check=skip=FromPlatformFlagConstDisallowed
# Container for the ZKA-PR artifact (any OS; the recommended route on macOS).
#   docker build -t zkapr .                                  # runs setup.sh inside the image
#   docker run --rm -it zkapr ./run_one.sh bench/sv/sv6_css2003.c
# The image is linux/amd64, the platform the artifact was tested on. Docker Desktop on Apple
# silicon runs it under emulation. It is slower but the circuits and results are the same.
FROM --platform=linux/amd64 ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
      build-essential git curl ca-certificates python3 python3-numpy python3-matplotlib \
      nodejs npm cargo rustc \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /zkapr
COPY . .
RUN chmod +x ./*.sh && ./setup.sh
CMD ["bash"]
