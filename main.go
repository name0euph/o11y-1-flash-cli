package main

import (
	"os"

	"github.com/name0euph/o11y-1-flash-cli/cmd"
)

func main() {
	if err := cmd.Execute(); err != nil {
		os.Exit(1)
	}
}
