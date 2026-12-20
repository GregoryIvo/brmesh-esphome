#pragma once
#include "light_output.h"
namespace esphome::light {
class LightEffect {
 public:
  explicit LightEffect(const char *name) : name_(name) {}
  virtual ~LightEffect() = default;
  virtual void start() {}
  virtual void stop() {}
  virtual void apply() = 0;
  const char *get_name() const { return name_; }
  void init_internal(LightState *state) { state_ = state; }
 protected:
  LightState *state_{nullptr};
  const char *name_;
};
#ifndef BRMESH_TEST_OLD_ESPHOME
inline bool LightState::set_external_state(const LightColorValues &values) {
  if (write_pending)
    return false;
  const bool had_effect = effect != nullptr;
  if (had_effect) { auto *stopping = effect; effect = nullptr; stopping->stop(); }
  current_values = values; remote_values = values;
  if (had_effect) published++;
  return true;
}
#endif
}
