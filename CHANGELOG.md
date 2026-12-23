# Changelog

## 2026-12-22
- `brmesh_drift` speed can be changed at runtime: effects without their own `interval` follow the hub's new
  `drift_interval` (`set_drift_interval()` from a lambda), and a running effect takes a new value over at once.
- `brmesh_drift` intervals down to 500 ms (was 3 s). A change is on air for at most 40 % of the interval.

## 2026-12-20
- New effect `brmesh_drift`: every bulb of a light holds one of the listed colors and, about once per
  `interval`, one bulb moves to another color. The ESP32 runs it with ordinary commands (one group command per
  color at the start and on a brightness change, then one direct command per change, no state query), so it
  keeps the brightness set in Home Assistant, which the bulb-side modes cannot.
- Entities that share bulbs: a command from another entity, a button or an action ends a running drift on a
  light whose bulbs it covers. After a dropped burst an entity re-sends its state only to the bulbs that
  nothing else has commanded since. Before, every entity re-sent its last state to all of its bulbs, so an
  older state could overwrite a newer one.
- Entities that share bulbs: an entity drops the replies it kept from before another entity's command to
  the same bulbs. Before, it went on counting them, so it could show "on" for many minutes after another
  entity had switched its bulbs off, until every bulb had answered a later query.

## 2026-12-19
- ESPHome 2026.12 compatibility: the 21 built-in modes are now added through the light's `effects:` list
  instead of calling `LightState::add_effects()` directly, which no longer compiles (`'class
  esphome::light::LightState' has no member named 'add_effects'`). Effects from the YAML and the built-in modes
  share one table; a YAML effect with the same name as a built-in mode replaces it.

## 2026-10-21
- Licensed under EPL-2.0.

## 2026-10-20
- Gateway-side pairing: discovery scan, address allocation from the declared addresses, discovery response,
  confirmation by heartbeat or status reply, `on_device_paired` trigger. Fixed the discovery scan body (default-key
  XOR, as the native library does).
- `tools/brmesh_backup.py`: decode the app's backup into mesh key, devices, rooms and YAML.
- Public README, walkthrough and protocol reference.

## 2026-09-16
- Bulb status replies decoded (layout confirmed on 17 bulbs); grouped entities aggregate fresh member reports only.
- Relayed frames recognised instead of rejected.
- Bulb-side animations exposed as Home Assistant effects (21 presets + `brmesh_mode`).
- Fixed Home Assistant "unsupported color mode brightness" by advertising RGB + color temperature only.

## 2026-09-14
- Transmit engine rewrite: continuous airtime per packet (`command_airtime`), per-entity preemption, retry of
  dropped writes, automatic BLE stack restart, scanning only when needed, max TX power, random sequence seeds.
