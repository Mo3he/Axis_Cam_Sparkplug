# Changelog

## Unreleased

- When the broker and the group or node name were changed in one save, the app
  could send its first message with the new names to the old broker. It now
  switches the edge node off until the new broker is set.
- A metric for an AXIS Object Analytics occupancy scenario with a negative ID got
  no value at the start, only at the next change of the count. Cameras used with
  AXIS Camera Station can have scenarios with such IDs.
- The log now says why there is no count at the start: Object Analytics did not
  answer (with the HTTP status), or has no count for that scenario.

## 0.1.2 - 2026-12-22

- Release 0.1.2.
- **Security:** another website could change the app's settings through the
  browser of somebody who was logged in to the camera. Changes now need the
  header `X-Sparkplug-Action`, which other websites can't send. Scripts that change
  settings through `api/` must send it too, with any value.
  The camera's own API can still be misused this way, which Axis
  [can't change](https://www.axis.com/files/faq/Advisory_Cross-Site_Request_Forgery.pdf):
  don't open other websites while logged in as an administrator.
- Update the bundled cJSON to 1.7.19 (hardening fixes from upstream).
- New look for the app's page, like Event Engine and the camera's own pages: a
  menu on the left, light and dark, and a layout for phones. It opens on Status,
  with the metrics and their live values, or on Settings while there is no broker
  or group yet. All settings and functions are the same.
- The page tells when there is a newer version, with a link to it, and has a
  *Check for updates* button. The browser asks GitHub at most once a day.
- The menu can be reduced to its icons, with the button at the left of the header.
- Asked to stop while it was still starting, as right after an update, the app
  could miss that and stop only after up to 90 seconds. It now stops at once.
- Stopping the app could take up to 90 seconds, until AXIS OS ended it. It now
  stops at once.
- After an update, the browser fetches the page's new style and script files by itself.
  Before, it could go on using the old ones, and the page looked wrong until a forced refresh.

## 0.1.1 - 2026-11-30

- Release 0.1.1.
- Starts on AXIS OS 11.11 again: the app used an event API that only exists
  from AXIS OS 12 and stopped at start with "undefined symbol". On OS 11 it now
  falls back to the older API.

## 0.1.0

- First beta: Sparkplug B edge node (Sparkplug 3.0 and B 2.2) with metrics
  bound to device events, report by exception, buffering and historical
  replay, primary host STATE, writable metrics that send a device event, TLS
  with a private CA and client certificates, and a settings page with an event
  picker.
