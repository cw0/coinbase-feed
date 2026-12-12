// Command coinbase-feed is the boundary service between Coinbase and the lab.
package main

import (
	"fmt"
	"os"
	"os/signal"
	"syscall"
)

func main() {
	fmt.Println("coinbase-feed starting")

	// TODO: connect to the Coinbase websocket feed.

	stop := make(chan os.Signal, 1)
	signal.Notify(stop, syscall.SIGINT, syscall.SIGTERM)
	<-stop
	fmt.Println("coinbase-feed stopping")
}
