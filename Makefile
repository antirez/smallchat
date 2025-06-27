all: smallchat-server smallchat-client
CFLAGS=-O2 -Wall -W -std=c99

smallchat-server: smallchat-server.c chatlib.c chatlib.h
	$(CC) smallchat-server.c chatlib.c -o smallchat-server $(CFLAGS)

smallchat-client: smallchat-client.c chatlib.c chatlib.h
	$(CC) smallchat-client.c chatlib.c -o smallchat-client $(CFLAGS)

clean:
	rm -f smallchat-server
	rm -f smallchat-client
