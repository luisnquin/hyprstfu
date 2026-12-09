package main

import "testing"

func TestHasAncestorIn(t *testing.T) {
	parents := map[int]int{10: 1, 20: 10, 30: 20, 40: 1, 50: 50}
	clients := map[int]bool{10: true}

	for pid, want := range map[int]bool{10: true, 30: true, 40: false, 50: false, 99: false} {
		if got := hasAncestorIn(pid, parents, clients); got != want {
			t.Errorf("hasAncestorIn(%d) = %v, want %v", pid, got, want)
		}
	}
}
