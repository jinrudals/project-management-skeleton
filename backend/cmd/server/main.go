package main

import (
	"log"
	"os"

	"github.com/gin-gonic/gin"

	"github.com/jinrudals/project-management-skeleton/backend/internal/health"
)

func main() {
	r := gin.Default()
	health.Register(r)

	addr := os.Getenv("LISTEN_ADDR")
	if addr == "" {
		addr = ":8080"
	}
	if err := r.Run(addr); err != nil {
		log.Fatal(err)
	}
}
