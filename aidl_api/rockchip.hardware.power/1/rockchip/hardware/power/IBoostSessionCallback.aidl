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

/**
 * Interface for boost session callback.
 * This interface is used to notify clients about the status of boost session creation.
 */
package rockchip.hardware.power;

import rockchip.hardware.power.IBoostSession;

/**
 * Stability annotation for vendor interfaces.
 */
@VintfStability
interface IBoostSessionCallback {
    /**
     * Called when a boost session is created.
     *
     * @param status The status of the session creation.
     *               0 indicates success, non-zero values indicate failure.
     * @param session The created boost session object.
     *                This will be null if the session creation failed.
     */
    void onSessionCreated(int status, IBoostSession session);
}
