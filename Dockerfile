FROM python:3
LABEL maintainer="abotrab.ahmad3099@gmail.com"

ENV PYTHONUNBUFFERED 1

COPY ./requirements.txt /temp/requirements.txt
COPY ./requirements.dev.txt /temp/requirements.dev.txt
COPY ./app /app
WORKDIR /app
EXPOSE 8000

ARG DEV=False
RUN python -m venv /py & \
    /py/bin/pip install --upgrade pip \
    /py/bin/pip install -r /temp/requirements.txt && \
    if [ $DEV = "true" ] ; \
        then /py/bin/pip install -r /temp/requirements.dev.txt\
    fi && \
    rm -rf /temp && \
    adduser \
        --disable-password \
        --no-create-home \
        django-user

ENV PATH="/py/bin:$PATH"

USER django-user
