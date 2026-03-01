FROM perl:5.38

RUN apt-get update && \
    apt-get install -y git make && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /opt
RUN git clone https://github.com/exiftool/exiftool.git && \
    cd exiftool && \
    perl Makefile.PL && \
    make

ENV PATH="/opt/exiftool:${PATH}"
WORKDIR /data

ADD ./convert_json.py /app/convert_json.py
ENTRYPOINT ["bash"]
