# fdm 3d printer

**a corexy 3d printer i am making from zero with a 235 x 235 x 250 mm print size**

the cad and code and wiring are done but nothing is ordered or built yet so everything here is only checked on the computer till now

[journal](JOURNAL.md) · [cad](cad/) · [code](code/) · [wiring](#wiring) · [parts list](BOM.csv) · [how to build it](#how-to-build-it)

![the full printer from the front](workflow/images/49-full-printer-front.png)

i wanted a printer in 45 to 50k rupees and a ready made one is easy but then there is nothing to build so i designed my own in fusion

| frame | head | boards |
|:---:|:---:|:---:|
| ![frame](workflow/images/01-frame.png) | ![head](workflow/images/08-toolhead.png) | ![boards](workflow/images/27-boards-on-base.png) |
| [picking corexy](JOURNAL.md#december-12-2026-picking-corexy-and-making-the-frame) | [the belts on the head](JOURNAL.md#december-15-2026-holding-the-belts-on-the-head) | [the base panel](JOURNAL.md#december-19-2026-base-panel-and-all-its-holes) |

## what it is

| | |
|---|---|
| print size | 235 x 235 x 250 mm |
| frame | 420 x 420 x 500 mm in 2020 extrusion |
| x and y | mgn12h rails and 2 belts of 6 mm |
| bed | 270 w and lifted by 2 lead screws with their own motors |
| hotend | v6 type 24 v 60 w and 260 c max |
| extruder | orbiter v2 sitting on the head |
| board | btt octopus v1.1 with 5 tmc2209 drivers |
| brain | raspberry pi zero 2 w running klipper |
| speed for now | 200 mm/s and 2000 mm/s2 |

it should print pla petg and tpu but that is the plan and not tested

## how it works

the head moves on top and the bed only goes up and down so a tall print dosent shake

2 motors stay on the frame and pull 2 belts and both work together if they turn the same way the head goes in one direction and if they turn opposite it goes in the other

before a print the probe touches the bed on the left and right and the 2 bed motors turn separately till both sides are level then it checks 25 points and follows the small bumps

the pi does the thinking and the octopus board only turns the motors and heaters

## what is checked

| check | result |
|---|---|
| head in all 4 corners with bed up and down in cad | nothing hits |
| a little past the limits in cad | the switch gets pressed first |
| belt length in every corner | 1412.2 mm for both |
| homing and levelling and start and pause and end in offline klipper | works |
| wrong moves like x 240 and z 251 | stopped |
| heater tuning | not checked it needs a real heater |
| firmware for the board | not made yet there is no pi |
| wires hitting something | not checked they are not in the cad |
| how strong the brackets are | not calculated |
| a real print | not done |

the offline one uses a pretend board and a flat bed so it checks the code and not the printer

## parts

50 items and **$556.18** without shipping and filament which is 52011 rupees at 93.53 for a dollar so its 2011 over my limit bcz the rails were only in stock as sets

39 prices are from the shop pages and the 11 with a local shop or service are my guess

<details>
<summary>full parts list</summary>

price is for 1

| part | quantity | price | link |
|---|:---:|---:|---|
| 2020 extrusion 500 mm | 5 | $2.56 | [buy](https://robu.in/product/easymech-20x20-t-slot-aluminium-extrusion-profile-500-mm/) |
| 2020 extrusion 1500 mm | 2 | $7.90 | [buy](https://robu.in/product/easymech-20x20-t-slot-aluminium-extrusion-profile-1500-mm/) |
| 2020 extrusion 1000 mm | 2 | $4.91 | [buy](https://robu.in/product/easymech-20x20-t-slot-aluminium-extrusion-profile-1000-mm/) |
| mgn12h rail 0.5 m with carriage | 2 | $24.36 | [buy](https://www.electronicscomp.com/mgn12h-linear-guide-rail-0.5m-with-sliding-block) |
| mgn12h rail 1 m with carriage | 1 | $34.40 | [buy](https://www.electronicscomp.com/mgn12h-linear-guide-rail-1m-with-sliding-block) |
| nema17 motor 4.2 kg-cm | 4 | $7.25 | [buy](https://www.electronicscomp.com/nema17-4.2kg-cm-single-shaft-stepper-motor) |
| orbiter v2 extruder with motor | 1 | $48.10 | [buy](https://dc3d.in/shop/voron-v2-4-parts/orbiter-extruder-v2-0/) |
| v6 hotend 24v 60w set 1 | 1 | $20.30 | [buy](https://dc3d.in/shop/voron-v2-4-parts/v6-voron-hotend-with-bimetal-heatbreak-24v-60w/) |
| btt octopus v1.1 f407 | 1 | $72.69 | [buy](https://dc3d.in/shop/voron-v2-4-parts/bigtreetech-octopus-v1-1-f407-control-board/) |
| tmc2209 v1.3 driver | 5 | $4.80 | [buy](https://dc3d.in/shop/voron-v2-4-parts/bigtreetech-tmc2209-v1-3-stepper-motor-driver/) |
| raspberry pi zero 2 w with header | 1 | $30.67 | [buy](https://robu.in/product/raspberry-pi-zero-2-w-with-header/) |
| sandisk micro sd 64 gb | 1 | $4.16 | [buy](https://makerbazar.in/products/sandisk-64gb-micro-sd-card-class-10-memory-card-for-mobile-rpi) |
| mean well lrs-350-24 | 1 | $25.85 | [buy](https://www.electronicscomp.com/lrs-350-24-mean-well-power-supply-350w-24v-14.6a) |
| creality ender 3 s1 hotbed 24v 270w | 1 | $21.06 | [buy](https://robu.in/product/creality-hotbed-kit-for-ender-3-s1/) |
| pei sheet 235 x 235 with magnet | 1 | $17.60 | [buy](https://robu.in/product/two-trees-double-side-pei-texturedpei-235x235-hotbed-for-3d-printer/) |
| 10 mm smooth rod 400 mm | 4 | $1.66 | [buy](https://novo3d.in/10mm-smooth-rod/) |
| lm10uu bearing | 4 | $0.63 | [buy](https://novo3d.in/lm10uu-10mm-bearing/) |
| t8 lead screw 400 mm 4 start with nut | 2 | $3.02 | [buy](https://zbotic.in/product/400mm-trapezoidal-4-start-lead-screw-8mm-thread-2mm-pitch-lead-screw-with-copper-nut/) |
| coupler 5 mm to 8 mm | 2 | $0.95 | [buy](https://www.electronicscomp.com/aluminum-flexible-coupling-coupler-helical-shaft-5mm-x-8mm) |
| gt2 belt 6 mm wide 5 m | 1 | $4.18 | [buy](https://robu.in/product/5-meter-x-gt2-open-timing-belt-6mm-width/) |
| gt2 20t idler with teeth 5 mm bore | 6 | $1.05 | [buy](https://robu.in/product/2gt-20-teeth-pulley-wheel-for-belt-6mm-perlin/) |
| gt2 idler without teeth 5 mm bore | 2 | $0.78 | [buy](https://novo3d.in/idler-pulley/) |
| gt2 20t pulley 5 mm bore | 2 | $1.06 | [buy](https://dc3d.in/shop/voron-v2-4-parts/gt2-timing-pulley-20teeth-5mm-bore/) |
| sn04-p probe pnp normally open | 1 | $1.41 | [buy](https://robu.in/product/green-sn04-p-pnp-dc10-30v-inductive-proximity-sensor-switch/) |
| 5015 blower 24v | 1 | $5.87 | [buy](https://dc3d.in/shop/electronics/fans/5015-blower-fan-gdstime-make/) |
| 3010 fan 24v | 1 | $4.27 | [buy](https://dc3d.in/shop/electronics/fans/3010-axial-fan-gdstime-make/) |
| limit switch with 3 pins | 2 | $0.20 | [buy](https://novo3d.in/mechanical-limit-switch/) |
| thermal fuse 125 c 15a | 1 | $2.13 | [buy](https://dc3d.in/shop/voron-v2-4-parts/thermal-fuse-125-degree/) |
| inlet with switch and fuse holder | 1 | $1.65 | [buy](https://www.flipkart.com/symfonia-10a-250v-ac-rocker-switch-power-socket-3-pin-iec320-c14-inlet-module-plug-fuse-electronic-components-hobby-kit/p/itm89012703a8021) |
| mains cord 3 pin to c13 | 1 | $0.74 | [buy](https://makerbazar.in/products/240v-ac-power-cord-3-pin-to-iec-c-13-female-cable) |
| t5a 250v slow blow fuse 5x20 | 3 | $0.11 | local shop |
| blade fuse holder 10 awg | 1 | $1.66 | [buy](https://sharvielectronics.com/product/10awg-50a-copper-wire-waterproof-in-line-blade-fuse-holder/) |
| blade fuse holder 18 awg | 2 | $0.43 | [buy](https://sharvielectronics.com/product/18awg-15a-copper-wire-waterproof-in-line-blade-fuse-holder/) |
| 15a blade fuse | 2 | $0.07 | [buy](https://sharvielectronics.com/product/15a-car-blade-fuse/) |
| 7.5a blade fuse | 4 | $0.08 | [buy](https://sharvielectronics.com/product/7-5a-car-blade-fuse/) |
| 2020 corner bracket | 16 | $0.27 | [buy](https://dc3d.in/shop/hardwares/corner-bracket-for-2020-extrusion/) |
| m5 hammer t-nut 10 pack | 6 | $2.02 | [buy](https://robu.in/product/easymech-m5-ms-t-nut-hammer-head-for-2020-series-aluminium-extrusion-profile-10-pcs/) |
| m5 x 12 bolt 10 pack | 6 | $0.81 | [buy](https://www.electronicscomp.com/ht-socket-button-head-cap-allen-bolt-m5-x-12-10-pieces-pack) |
| m3 hammer t-nut 10 pack | 3 | $1.41 | [buy](https://robocraze.com/products/hammer-drop-in-t-nut-m3-10-6-t) |
| m3 bolts mixed | 1 | $4.28 | local shop |
| m4 bolts and washers and standoffs | 1 | $4.28 | local shop |
| rubber feet | 4 | $0.52 | [buy](https://dc3d.in/shop/voron-v0-1-parts/rubber-feet-38mm-x-19mm-2/) |
| wires | 1 | $9.62 | local shop |
| ring terminals and ferrules and sleeving | 1 | $5.35 | local shop |
| micro usb otg to usb c data cable | 1 | $2.14 | local shop |
| bed foam 235 x 235 x 5 mm | 1 | $2.67 | local shop |
| front idler brackets and top corner plates | 1 | $8.55 | local laser cutting |
| base panel 420 x 420 x 3 mm | 1 | $5.35 | local laser cutting |
| printed parts in abs or asa | 1 | $16.04 | local printing service |
| v-0 filament or print | 1 | $4.28 | local printing service |
| **total** | | **$556.18** | |

</details>

## before you buy or print

these are the sizes i assumed bcz i dont have the real parts yet so measure them first

- bed screw holes are 170 x 170 mm in my cad
- mains inlet hole is 27.5 x 47.5 mm
- limit switch holes are 9.5 mm apart
- blower is 51 x 51 x 15 mm and probe is 18 x 18 x 36 mm
- idlers should be 18 x 8.5 mm
- the lead screw nut has a 22 mm flange with 4 holes on a 16 mm circle

the blower plate has no screw holes yet so that has to be added when the real blower comes

also ask the seller if the thermal fuse is ok for 24 v dc bcz the page only says 220 v and check that the mains cord is 6 a or more

## printed parts

there are 25 files in [cad/stl](cad/stl/) and they make 30 pieces the number at the end of the name is how many to print so `16_rod_foot_left_x2.stl` means 2

- **toolhead mount and clip and duct** in abs or asa bcz pla goes soft near the hotend
- **files with v0 in the name** only in v-0 filament they cover the 230 v side and normal plastic can burn
- **2 front idler brackets and 4 top corner plates** are 5 mm metal and not printed so they have no stl take them from the [step file](cad/fdm.step)

## wiring

**230 v can kill so unplug it from the wall before opening any cover and get someone who knows mains wiring to check that side before the first power on**

![full wiring](workflow/images/wiring/15-full-wiring-new-probe.png)

the picture has similar parts from the library so the bed and probe and fans look a little different from the real ones and the thermal fuse says 130 c there but the one in the parts list is 125 c

the probe goes straight to the board with no resistor if you see a 4.7k one in the old pictures in the journal dont fit it bcz it keeps the signal on all the time

the file is [fdm-wiring.ckt](workflow/wiring/fdm-wiring.ckt) and it opens in cirkit designer

### mains side

| from | to | wire |
|---|---|---|
| wall | inlet | 3 pin cord with earth 6 a or more |
| inlet L | supply L | brown 1 sq mm |
| inlet N | supply N | blue 1 sq mm |
| inlet earth | supply earth | green 1 sq mm |
| supply earth | frame and base panel and bed plate | green 1 sq mm |

the inlet gets a T5A 250 V slow fuse in the live wire

scrape the coating off the metal where the earth wires go bcz the coating dosent conduct

### 24 v side

each one gets its own plus and minus wire from the supply and the fuse goes in the plus wire near the supply

| from | to | wire | fuse |
|---|---|---|---|
| supply | bed power on the octopus | 14 awg | 15 a |
| supply | motor power on the octopus | 18 awg | 7.5 a |
| supply | main power on the octopus | 18 awg | 7.5 a |

the thermal fuse goes in the plus wire between the octopus and the bed and it is clamped under the bed so it cuts the heat even if the board fails

### octopus board

| part | plug | pin in the code |
|---|---|---|
| left belt motor | MOTOR0 | step PF13 dir PF12 |
| right belt motor | MOTOR1 | step PG0 dir PG1 |
| left bed motor | MOTOR2_1 | step PF11 dir PG3 |
| right bed motor | MOTOR3 | step PG4 dir PC1 |
| extruder motor | MOTOR4 | step PF9 dir PF10 |
| bed heater | BED | PA1 |
| bed thermistor | TB | PF3 |
| hotend heater | HE0 | PA2 |
| hotend thermistor | T0 | PF4 |
| blower | FAN0 | PA8 |
| hotend fan | FAN1 | PE5 |
| x switch | the switch plug for PG6 | PG6 |
| y switch | the switch plug for PG9 | PG9 |
| probe | PROBE | PB7 |
| pi | usb for data and 5 v and gnd from the board | |

- **probe** brown to plus and blue to minus and black to signal
- **switches** use COM and NC on signal and gnd and leave the third pin of the plug empty then a broken wire looks like a pressed switch and homing stops
- **motors** dont trust the wire colours find the 2 coil pairs with a meter 2 wires of the same coil show a few ohms
- **drivers** only the uart jumper stays under each one
- **fan and probe jumpers** on 24 v
- **usb power jumper** off

**never plug or unplug a motor when the power is on it can kill the driver**

## how to build it

i havent built it yet so this is the order from the cad and i will fix it here if something changes

**step 1:** cut the extrusion

| buy | cut each into |
|---|---|
| 5 of 500 mm | 4 stay as posts and 1 is cut to 400 mm for the x beam |
| 2 of 1500 mm | 3 x 380 mm and 1 x 300 mm |
| 2 of 1000 mm | 2 x 380 mm and 1 x 200 mm |

then make m5 threads in the ends of the posts and drill a 5.5 mm hole 5 mm from each end of the x beam

**step 2:** cut one 330 mm piece from each of the 3 rails and take the carriage off before cutting and dont let it slide off the open end or the balls fall out then cut the lead screws to 350 mm

**step 3:** join the frame with 12 corner brackets and the 4 top plates and check that it is square then put the base panel and feet

**step 4:** put the z motors and rods and lead screws and then the bed carriers the nut sits on top of the carrier so the weight of the bed pushes it down

**step 5:** join the 2 layers of the bed frame with 4 brackets and put the bed on the 18 mm spacers with the foam under it

**step 6:** put the y rails and for the x beam first the 4 carriage screws and the m5 nut then slide the beam in and then the bolt from below and after that the 2 belt motors with their brackets and pulleys at the back and the idlers at the front and on the beam the 2 smooth idlers are on the beam where the back of the belt touches

**step 7:** put the head mount on the carriage with 4 m3 screws before the hotend bcz you cant reach them after then the hotend and its clip and the extruder and fans and probe

**step 8:** cut each belt around 1.5 m and press the ends in the teeth on the head and put the cover then slide the front idlers to make it tight and cut the extra

**step 9:** put the supply and boards on the base and do the wiring from the tables above and tie the wires at the anchors so they hang free

**step 10:** slide the x stop till the switch clicks 1 to 2 mm past the right limit this matters bcz at 3 mm the head already hits a rod holder

## first power on

do these in order and stop if one is wrong

**with the plug out and a meter**

1. earth pin to supply case and frame and base and bed is under 1 ohm each
2. inlet switch on and no short between live and neutral and earth
3. no short between plus and minus on the 24 v side
4. bed is around 2.1 ohm and hotend is around 9.6 ohm
5. the switch on the supply is on 230 and not 115 or it will die
6. all covers are on

**only the supply**

7. take the 24 v wires off the board then plug in and check 24 v and the right plus and minus on all 3 pairs then unplug

**with the board**

8. connect the board without the drivers and heaters and put the code on it from the next part
9. check that both thermistors show the room temperature
10. unplug and fit the drivers the right way round and then test one thing at a time

dont leave it running alone and after the first hour unplug it and feel the plugs warm is ok but hot means a loose joint

## putting the code

the scripts were only tested with fake folders and a fake compiler and the sending one is not tested at all

read the marking on the chip of the octopus first **these settings are only for the f407** the f446 needs different ones

**1.** put an os with klipper and mainsail on the sd card of the pi

**2.** send the code from your computer and put your own user and address

```sh
./code/setup/send_to_pi.sh user@pi-address
```

**3.** make the firmware on the pi

```sh
bash ~/fdm-code/firmware/build.sh
```

**4.** copy `firmware.bin` to an empty fat32 sd card and put it in the octopus and turn it on then join the usb cable to the pi

**5.** put the config in place

```sh
bash ~/fdm-code/setup/install.sh
```

it makes a backup of the old files and finds the board by itself and it dosent overwrite your saved calibration then run `FIRMWARE_RESTART` in mainsail

**6.** for orcaslicer copy the [start](code/slicer/orcaslicer_start.gcode) and [end](code/slicer/orcaslicer_end.gcode) lines in the machine gcode of the printer

## testing and tuning

type these in the mainsail console one by one and keep a hand on the power switch when something moves

| command | what it does |
|---|---|
| `CHECK_SWITCHES` | shows both switches and the probe press each by hand and run it again |
| `CHECK_TEMPS` | shows both temperatures |
| `BUZZ_MOTOR MOTOR=LEFT` | shakes one motor also RIGHT and Z_LEFT and Z_RIGHT and EXTRUDER |
| `TEST_LEFT_MOTOR` | head should go right and back |
| `TEST_RIGHT_MOTOR` | head should go right and front |
| `TEST_Z_MOTORS` | left side goes down 1 mm and then the right side |
| `G28` | homes y then x then z |
| `TUNE_HOTEND` and `TUNE_BED` | tunes the heaters then run `SAVE_CONFIG` after each |
| `CALIBRATE_PROBE_HEIGHT` | sets how high the nozzle is |
| `CHECK_PROBE` | shows how much the probe changes every time |
| `CALIBRATE_EXTRUDER` | pushes 100 mm and you measure how much really went in |
| `START_PA_TOWER` | run it before a tower print to tune the pressure |

**test the probe before homing** it should be open with nothing near it and triggered with metal under it if its wire is broken it looks same as no metal and the bed will not stop

if a motor goes the wrong way add or remove the `!` on its `dir_pin` in `printer.cfg`

check the thermistor types in [printer.cfg](code/klipper/printer.cfg) before heating bcz i used the common ones and a wrong one shows the wrong temperature and can overheat

## why some things are like this

- **bed is limited to 80%** bed and hotend and motors together are 370 w and the supply is 350 w
- **homes y before x** if x goes first the probe can hit a rod holder
- **2 limit switches** without them the head hits something 3 mm past the limit
- **slow speed for now** the belt only holds around 5 teeth of the motor pulley
- **keep the bed at 100 c or less** the thermal fuse cuts at 125

## things still not good

- the probe cant reach the edges so only x 30 to 205 and y 15 to 195 is measured
- the head clears the rod holders by only 2.5 mm
- i dont know how good the air from the duct is
- no cover around the printer so abs will be hard and the extruder is 19 mm above the frame so a lid has to be taller

## whats in the folders

| folder | what |
|---|---|
| [cad](cad/) | full printer in f3d and step and the stl files |
| [code/klipper](code/klipper/) | config and macros and test commands |
| [code/firmware](code/firmware/) | makes the firmware for the octopus |
| [code/setup](code/setup/) | sends and installs the code on the pi |
| [code/slicer](code/slicer/) | start and end lines for orcaslicer |
| [workflow](workflow/) | wiring file and pictures |

## credits

- [klipper](https://github.com/Klipper3d/klipper) and its [octopus v1.1 pins](https://github.com/Klipper3d/klipper/blob/master/config/generic-bigtreetech-octopus-v1.1.cfg)
- [bigtreetech guide](https://github.com/bigtreetech/BIGTREETECH-OCTOPUS-V1.0/blob/master/Firmware/Klipper/README.md) for the f407 settings
- [mean well lrs-350 datasheet](https://www.meanwell.com/Upload/PDF/LRS-350/LRS-350-SPEC.PDF) for the supply limits
- grabcad models of the rail by Emil Wallberg and the motor by PENNEL Patrice and the hotend by Mauricio Zavaleta and also the orbiter and octopus and supply and pi from there
