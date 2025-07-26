/*
 * Copyright (C) 2025 The Rockchip Open Source Project
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package rockchip.hardware.power;

import rockchip.hardware.power.IBoostSession;
import rockchip.hardware.power.BoostProfile;
import rockchip.hardware.power.BoostSessionTag;
import rockchip.hardware.power.BoostConfig;
import rockchip.hardware.power.IBoostSessionCallback;

/**
 * IMagicBoost is the main interface for the MagicBoost performance framework.
 *
 * It allows clients to manage performance profiles, create sessions, and apply system-wide boosts.
 */
@VintfStability
interface IMagicBoost {
    /**
     * Creates a performance boost session for a client.
     *
     * @param tag A BoostSessionTag containing identifiers like pid and tid.
     * @return An IBoostSession binder object for session-specific requests.
     */
    IBoostSession openSession(in BoostSessionTag tag);

    /**
     * Asynchronously creates a performance boost session for a client.
     *
     * @param tag A BoostSessionTag containing identifiers like pid and tid.
     * @param callback The callback to be invoked when the session creation is complete.
     */
    oneway void openSessionAsync(in BoostSessionTag tag, in IBoostSessionCallback callback);

    /**
     * Registers a new performance profile from a configuration.
     *
     * @param config The definition of the new profile.
     */
    oneway void registerBoostConfig(in BoostConfig config);

    /**
     * Unregisters a previously registered performance profile.
     *
     * @param configName The name of the profile to unregister.
     */
    oneway void unregisterBoostConfig(in String configName);

    /**
     * Retrieves a list of all available predefined performance profiles.
     *
     * @return An array of BoostProfile objects.
     */
    BoostProfile[] getAvailableProfiles();

    /**
     * Checks if a performance profile with the given name is supported.
     *
     * @param profileName The name of the profile to check.
     * @return True if the profile is supported, false otherwise.
     */
    boolean isProfileSupported(in String profileName);

    /**
     * Applies a one-time performance boost for a specific process.
     *
     * @param pid The process ID to boost.
     * @param durationMs The duration of the boost in milliseconds.
     */
    oneway void boostProcess(in int pid, in int durationMs);

    /**
     * Sets the CPU affinity for a given thread.
     *
     * @param tid The thread ID to apply the affinity to.
     * @param cpuMask The bitmask representing the desired CPU cores.
     */
    oneway void setThreadAffinity(in int tid, in int cpuMask);

    /**
     * Enables or disables the global performance boost.
     *
     * @param enable True to enable the global boost, false to disable it.
     */
    oneway void enableBoostGlobal(in boolean enable);
}
