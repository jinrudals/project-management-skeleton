package health

import "github.com/gin-gonic/gin"

// Register mounts the health endpoint.
func Register(r gin.IRoutes) {
	r.GET("/healthz", func(c *gin.Context) {
		c.JSON(200, gin.H{"status": "ok"})
	})
}
