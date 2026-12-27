#!/bin/bash
set -e
cat > save.js <<'END_OF_FILE'
import { api } from "./api.js";

export async function loadCart(userId) {
  const res = await api.get(`/carts/${userId}`).catch(() => null);
  return res?.items ?? [];
}

export async function addItem(userId, item) {
  const items = await loadCart(userId);
  await api.put(`/carts/${userId}`, { items: [...items, item] });
  return "Saved!";
}
END_OF_FILE
