# old_orange - Orange Harvesting Job

Discover our new interactive farming system for harvesting oranges on your FiveM server.

![Preview](preview.gif)

## Main Features

* **Immersive Harvesting:** Fluid progress bar with full animation. The player visually equips a realistically oriented rake to shake the branches.
* **Synchronized Visual Effects:** Triggers a particle effect that makes oranges fall from the tree during the action.
* **Equipment System:** Players are required to purchase a rake from a farmer NPC before they can start working.
* **Dynamic Rewards:** The amount of oranges harvested per tree is random (defined minimum and maximum amounts) to prevent repetitive linear farming.
* **Integrated Selling:** A second NPC is located on the map, allowing players to instantly sell their entire stock of oranges.
* **Discord Logs:** Every key action sends an automated log to your Discord server.
* **Tree Cooldown:** An individual, configurable cooldown is applied to each tree after a harvest. Players cannot stay static in one spot and are forced to move from tree to tree.

## Dependencies

* `es_extended`
* `ox_lib`

## Installation

1. Download the script and place it in your `resources` folder.
2. Add `ensure old_orange` to your `server.cfg` file. Make sure it starts after `es_extended` and `ox_lib`.
3. **Important - Items Setup:** You must add the following items to your server's database or inventory system (like ox_inventory):
   * `orange` 
   * `rake` 
4. Configure your Discord webhook in the server-side script to enable logging.

## Configuration

The system is designed to be highly customizable. You can modify all settings in the `shared/config.lua` file:

* Tree locations
* NPC coordinates (Seller and Buyer)
* Item prices
* Action durations
* Cooldown timers
* Minimum and maximum harvest quantities