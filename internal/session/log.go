// Package session writes the session log: with LOG_LEVEL set (debug, info,
// warn, error) the game's events go to stderr, for example
//
//	LOG_LEVEL=info starbridge 2>starbridge.log
package session

import (
	"io"
	"log/slog"
	"os"
	"strings"
)

var logger = open()

func open() *slog.Logger {
	var level slog.Level
	name := strings.ToUpper(os.Getenv("LOG_LEVEL"))
	if name == "" || level.UnmarshalText([]byte(name)) != nil {
		return slog.New(slog.NewTextHandler(io.Discard, nil))
	}
	return slog.New(slog.NewTextHandler(os.Stderr, &slog.HandlerOptions{Level: level}))
}

// Info logs what happened: starts, orders, the ship's log.
func Info(msg string, args ...any) { logger.Info(msg, args...) }

// Debug logs the rest: keys, sizes.
func Debug(msg string, args ...any) { logger.Debug(msg, args...) }

// Error logs a failure.
func Error(msg string, args ...any) { logger.Error(msg, args...) }
