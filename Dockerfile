FROM perl:5.38

RUN apt-get update && \
    apt-get install -y git make python3 && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /opt
RUN git clone https://github.com/exiftool/exiftool.git && \
    cd exiftool && \
    perl Makefile.PL && \
    make

ENV PATH="/opt/exiftool:${PATH}"

COPY convert_json.py /app/convert_json.py
COPY extract_location.py /app/extract_location.py
COPY entrypoint.sh /app/entrypoint.sh
RUN chmod +x /app/entrypoint.sh

ENTRYPOINT ["/app/entrypoint.sh"]
