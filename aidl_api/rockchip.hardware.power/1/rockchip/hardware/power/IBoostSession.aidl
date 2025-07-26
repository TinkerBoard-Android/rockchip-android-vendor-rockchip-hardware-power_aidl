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

/**
 * Represents a client session for MagicBoost.
 *
 * Allows making stateful requests that are tied to the lifecycle of the client.
 */
@VintfStability
interface IBoostSession {
    /**
     * Acquires a boost profile to be applied.
     *
     * @param profileName The name of the predefined or registered profile.
     * @param hintDurationMs A hint for the expected duration of this request in milliseconds.
     *                       A value of 0 indicates an indefinite duration until released.
     */
    oneway void acquire(in String profileName, in int hintDurationMs);

    /**
     * Releases a previously acquired boost profile.
     *
     * @param profileName The name of the profile to release.
     */
    oneway void release(in String profileName);

    /**
     * Closes the session and releases all associated resources.
     */
    oneway void close();
}
