---
title: "fdm 3d printer"
description: "making my own corexy 3d printer in 45 to 50k rupees"
created_at: "2026-12-12"
---

## December 12, 2026: picking corexy and making the frame

wanted to make a 3d printer and the limit was 45 to 50k rupees so first had to decide which type a bed slinger is the cheapest but the bed moves front and back so tall prints shake and a ready made one is easy but then there is nothing to build but in corexy the bed only goes up and down and the head moves on top so the print dosent shake but it has more belts to set so went with corexy and kept the print size 235 x 235 x 250 mm bcz beds and plates in that size are cheap and easy to find then fixed the main things before opening the cad aluminium extrusion for the frame and linear rails for x and y and the extruder sitting on the head itself so it can print pla petg and tpu also a 32 bit board with quiet drivers running klipper and a probe so the bed levels by itself then split the money roughly between frame motion electronics hotend and bed and it came to around 44500 so 5500 was left for shipping and mistakes these were only rough numbers and not shop prices so each one has to be checked again before buying then started in fusion with the frame it is 2020 aluminium extrusion and 420 x 420 x 500 mm from outside it has 4 posts of 500 mm and 10 bars of 380 mm between them and 1 bar of 400 mm for the x beam and 2 bars of 300 mm and 2 of 200 mm under the bed bcz the head and the rails and the motors all need space around the bed so the frame is much bigger than 235 after making it the size was showing zero for everything so i didnt trust it and measured all 14 frame pieces one by one they were right only the reading was wrong

![a bed slinger the bed moves front and back on this one](workflow/images/35-bed-slinger-online.jpg)

![just the frame](workflow/images/01-frame.png)

**Total time spent: 2h**

## December 12, 2026: blocks first to see if everything fits

the frame was ready but i didnt know if everything will fit inside it so put simple blocks for the motors bed rails head and electronics only to see if it all fits inside no details yet and checked it with the head in all 4 corners and the bed fully up and fully down that makes 8 positions first time it failed the holes in the rod feet and the top rod holders were 5 mm off so the rods were going into the plastic and the left and right side are not the same so one part cant be used on both made separate left and right ones and checked all 8 positions again and after that nothing was touching this layout also fixed the main heights the nozzle stays at 400 mm and the bed goes from 150 to 400 mm so all the real parts have to fit around that

![first layout most of it is just blocks](workflow/images/02-full-layout.png)

**Total time spent: 3h**

## December 13, 2026: real parts and their grabcad models

blocks were fine for size but now had to pick real parts and the board was the main thing this printer has 5 motors 2 for the belts 2 for the bed and 1 for the extruder the cheaper skr mini has only 4 drivers so the 2 bed motors would have to share one and then the code cant level the bed also looked at the manta boards but went with btt octopus v1.1 it has space for more than 5 then for the rest took orbiter v2 extruder bcz it is small and has its own motor and v6 type hotend with 24 v 60 w heater and 4 nema17 motors and 5 tmc2209 drivers they are quiet and mean well lrs-350-24 supply and raspberry pi zero 2 w to run klipper and mgn12h rails for x and y and 10 mm rods for z to save money then compared prices for all of these from different shops many were old prices from search so marked which ones i saw on the shop page and which are only from search the rails were a big difference ready 350 mm ones were 4600 to 5800 each but a 0.5 m one was around 2200 so planned to buy longer and cut then went to grabcad bcz blocks dont tell where the screw holes are and looked there for the real models downloaded 10 zips for the rails motor hotend extruder supply octopus and pi and looked through them but not all were good one motion parts set was only meshes and not solid so cant use it properly and one hotend file had only the heater block inside and nothing else threw both and found solid ones for the hotend motor and carriage but people upload these by themselves so measured each one after importing the motor is 42.3 mm square and the body is 38 mm long and carriage is 27 x 48.2 mm and 10 mm high and hotend is 70.6 mm long and supply is 215 x 115 x 30 mm and octopus is 160 x 100 mm and pi is 65 x 30 mm so all of them look right from outside but the screw holes in these files can still be wrong so i will not drill anything until i hold the real part

![octopus board on the shop page](workflow/images/31-octopus-shop-page.jpg)

![raspberry pi zero 2 w picture from online](workflow/images/30-pi-zero-2-w-online.jpg)

![v6 hotend and orbiter extruder](workflow/images/03-hotend-and-extruder.png)

**Total time spent: 3h**

## December 13, 2026: deleted one empty folder and all parts were gone

started replacing the blocks with the real parts one by one motors carriages hotend extruder supply octopus and pi after importing there was one extra component which looked empty so deleted it and every grabcad part disappeared with it all of them were linked to that one undo brought it back and now i just leave it there and the octopus board was also sitting in the wrong place and not moving when i gave it a new position had to fix it separately so it sits on the base

![real parts inside the frame](workflow/images/04-real-parts.png)

**Total time spent: 3.5h**

## December 13, 2026: lead screw was inside the motor

now the real parts were in place so ran the same check of 8 positions again but with the real shapes and it found things the blocks didnt show the lead screw was starting at 76 mm height but the motor shaft goes up to 83.5 mm so both were inside each other moved the screw up also the extruder was cutting a little into its mount so noted that for when i make the real mount and no colours on the parts i keep it default grey only the downloaded ones can have their own and gave proper names to the important ones like nema17 motor and octopus board so i can find them later

![lead screw and the motor after moving it up](workflow/images/44-lead-screw-coupler.png)

**Total time spent: 2h**

## December 14, 2026: carriage was going off the rail

with real carriages the y rails were wrong at the end of the travel the carriage would run off the rail so moved both y rails back but moving the rails was not working properly in fusion i changed the position and they stayed in the same place so deleted them and made them again in the right place from 70 to 400 mm also made all 3 rails 330 mm and not 350 bcz then all three can be cut from one 1 m rail then checked the travel again so the carriage stays fully on the rail at both ends but the check still says carriage and rail are touching but that is bcz my rail is a plain bar without the real grooves it is the same small amount at every position so it is not a real problem then added up all the parts for the first time with better prices it was around 45900 and 20065 of that was seen on shop pages 16023 was from search and 9800 was my guess

![rails fixed](workflow/images/05-rails-fixed.png)

**Total time spent: 2.5h**

## December 14, 2026: understanding the corexy belts

this is the confusing part of corexy there are 2 belts and 2 motors and both motors work together for a straight move if both turn same way the head goes one direction and if they turn opposite it goes the other so the motors dont move they stay on the frame and only the head and beam move that is why it can be fast and the 2 belts are mirror of each other and one is above the other over the x beam one is at 462.5 mm height and the other at 471.5 mm the belt is 6 mm wide so there is 3 mm between them and they never touch and the path of one belt is head then left side idler then front left idler then left motor then back right idler then right side idler and back to the head the other one is the same but from the right side and the smooth idlers are on the moving beam one is lower on the left and one is upper on the right bcz that is where the back of the belt touches then drew both belts fully in the cad as belt a and belt b and looked from the top to follow the path all the way around

![belts from the top](workflow/images/06-belts-top.png)

**Total time spent: 3h**

## December 15, 2026: motors were not in line with the belts

each belt needs 1 motor pulley 3 idlers with teeth and 1 smooth one the smooth one is where the back side of the belt touches bcz the back has no teeth so in total 2 pulleys 6 toothed and 2 smooth but the motors were not in line with the belts so moved both up 19 mm and back 18 mm and made new brackets for them the front idlers sit in slots of 12 mm so they slide and thats how each belt gets tight all the belt pull comes on those 2 front brackets so they have to be 5 mm metal and not printed

![belts and idlers in the frame](workflow/images/07-belts.png)

**Total time spent: 2h**

## December 15, 2026: is the belt same length everywhere

next thing was the belt length bcz if it changes when the head moves it will go loose in one corner and tight in another so checked it with the head at every end of travel it is 1412.2 mm at every corner for both belts so it is right will cut 1.5 m each and trim after clamping so one 5 m pack is enough but one thing is not so good the belt only wraps around 92 degrees on the motor pulley and that is around 5 teeth it is a bit low so in the code i have to start slow and make it faster after testing also the belts in the cad are drawn for one position so if i drag the head they dont follow

![left side of the belts closer with the motor pulley at the top](workflow/images/26-belt-path-left-side.png)

**Total time spent: 2h**

## December 15, 2026: holding the belts on the head

the belt slots on the head were plain so the belt would just slip out so made teeth inside them 2 mm apart same as the belt and 10 teeth for each end there are 4 belt ends so 4 slots then a cover on top with 5 m3 screws so the belt cant come up and the 2 belts run at different heights so the slots are also at 2 heights the plan for fitting is press the belt end in the teeth then put the cover then slide the front idler to make it tight and after that cut the extra belt and the same mount also has to hold the hotend extruder fans and probe so it became the most complicated part of the whole printer also made the small cut for the extruder which was touching the mount before then checked the belts and the mount together at all the ends of the travel and nothing was hitting

![the mount and the belt cover](workflow/images/16-toolhead-mount-parts.png)

**Total time spent: 3h**

## December 16, 2026: nothing was holding the hotend

the head was looking complete but then saw that nothing holds the hotend up it was just sitting there in the cad so made a clip that slides in its groove from the front and one m3 screw locks it the mount also had no holes to fix it on the carriage so added 4 m3 holes these screws have to go in before the hotend

![hotend clip and the air duct](workflow/images/17-hotend-clip-and-duct.png)

**Total time spent: 2h**

## December 16, 2026: fans and the air duct

now the cooling 3010 fan infront for the hotend and 5015 blower on the left with a duct that brings the air to the nozzle the duct was cutting into the round part of the blower so trimmed it and checked again and the mount clip and duct all have to be abs or asa pla will go soft near the hotend and the fan and blower are 2 different jobs the small one only keeps the top of the hotend cold and the blower cools the plastic after it comes out

![toolhead from the front](workflow/images/08-toolhead.png)

**Total time spent: 2h**

## December 17, 2026: probe and checking the full head

next was the probe it is on the front right 21 mm right and 36 mm infront of the nozzle so it cant reach the back of the bed its face is 2.5 mm above the nozzle tip and it sits in slots so the height can change but i couldnt find proper drawings of the blower and the probe so both are only normal sizes from the internet have to measure the real ones before printing this and i dont know yet how good the air flow is then checked the full head at all 8 ends again and nothing was hitting but it clears the z rod holders by only 2.5 mm on both sides so the wires have to stay tidy there

![head in the full printer](workflow/images/09-with-toolhead.png)

**Total time spent: 3h**

## December 17, 2026: bed going up and down

2 lead screws with 2 motors and four 10 mm rods lifting the bed the nozzle stays at 400 mm height and the bed surface goes from 150 to 400 so that is the 250 mm of print height and the nut sits on top of the bed carrier so the weight of the bed pushes it down and the screws dont have to hold all of it it has a 22 mm flange and 4 m3 holes

![z drive and the bed](workflow/images/10-z-drive-and-bed.png)

**Total time spent: 2.5h**

## December 17, 2026: z motors were just floating

after the screws were in saw that the z motors were just floating nothing was holding them so made brackets with 4 legs that bolt on the base and the frame 4 m3 for the motor on top and m5 on the side and the rods also needed proper holding at both ends the feet got 2 m5 bolts each in the bottom bar and the top holders got 2 each in the middle bar and small grub screws press on the rod so it cant slide and with 2 motors the bed can also be levelled by the code left and right side can move separately

![one of the top rod holders](workflow/images/45-top-rod-holder.png)

**Total time spent: 2h**

## December 18, 2026: bed carriers

the carriers do many things at once they hold the bearings and the nut and the bed frame and there is one on each side and the bearing hole has a cut in it so one m3 screw squeezes it and the bearing cant move and there are ledges that go over the bed frame with m5 bolts 4 on each carrier the nut gets 4 small holes for m3

![bed carriers and z motor brackets](workflow/images/18-bed-carriers-and-z-brackets.png)

**Total time spent: 3.5h**

## December 18, 2026: bed frame and the heated bed

the carriers were done so now the frame that sits on them the bed frame is 2 layers of extrusion one going across the other so put 4 corner brackets where they meet and the heated bed sits on 4 spacers of 18 mm so there is space under it for foam and wires i took the bed screw holes as 170 x 170 mm but that is only what i think it is have to measure the real bed first the nut size is also the normal one so that has to be measured too then moved the bed fully up and fully down in the check to see the carriers dont hit the motor brackets below or the rod holders above

![bed frame from below](workflow/images/46-bed-frame-from-below.png)

**Total time spent: 3h**

## December 18, 2026: joining everything that was floating

went through the whole cad and looked for anything that is not joined to something and added 12 corner brackets on the frame and 4 on the bed frame and 4 plates of 60 x 60 mm on the top corners and joints that hold the x beam on both side carriages and tabs on the belt motor brackets so they also bolt to the back posts

![all brackets in](workflow/images/11-brackets-done.png)

**Total time spent: 2h**

## December 18, 2026: joining the x beam

the x beam joint took the most thinking it has 4 m3 screws in the carriage and 1 m5 that goes up from below into a nut that is trapped inside so the order matters first the carriage screws and the nut then the beam slides in and then the bolt and the x beam needs a 5.5 mm hole 5 mm from each end and the ends of the posts need m5 threads so there is some drilling to do but i didnt calculate how strong the brackets are and had forgotten the metal plates and small hardware in the cost before so it went up from 46300 to 47900

![x beam and the side rail from below](workflow/images/47-x-beam-from-below.png)

**Total time spent: 3h**

## December 19, 2026: base panel and all its holes

the base panel is 420 x 420 mm and everything electric sits on it so made all the holes for it m5 into the frame and 4 of m4 for the supply 150 x 50 mm apart and m3 for the octopus and the z motor brackets and m2.5 for the pi then put standoffs under both boards and 4 rubber feet below

![holes in the base from below](workflow/images/48-base-holes-from-below.png)

**Total time spent: 2h**

## December 19, 2026: checking everything together

now the big check this time with everything in it all brackets and electronics also with the head and bed at all 8 ends and once in the parked position it was comparing more than 3000 bodies but only one new thing came the standoffs were a little too tall and going a little into the octopus board so made them shorter and checked that again nothing else was hitting but this is only the cad it dosent know about wires

![full printer from the front this picture is from a little later](workflow/images/49-full-printer-front.png)

![both boards on their standoffs this picture is from a little later](workflow/images/27-boards-on-base.png)

**Total time spent: 2h**

## December 19, 2026: it would have crashed without limit switches

first plan was homing without switches the driver feels when the motor is stuck and stops there it saves 2 switches and the wires but in this design nothing solid is at the end so checked what gets hit first if the head goes past the limit and at the back the blower or probe hits a rod holder after just 3 mm and the head hits the belt idlers after 10 mm and the front has 25 mm free so it never even stops there

![the head near the rods and idlers](workflow/images/50-head-near-the-idlers.png)

**Total time spent: 2h**

## December 19, 2026: adding the x and y switches

homing without switches was not safe here so dropped that and added 2 small switches one for x and one for y the x switch rides on the back of the head on its own plate and hits a stop on the beam the y switch is on a bracket at the front right and the x stop can slide and it has to click 1 to 2 mm past the limit bcz at 3 mm it already hits so checked 13 positions this time normal travel and also a little past the limits only the switch gets pressed and nothing else touches before it and the 2 holes in the switch are 9.5 mm apart in my cad that is a normal size so measure the real one first

![x and y with the switches](workflow/images/14-limit-switches.png)

**Total time spent: 3h**

## December 19, 2026: covering the 230 v side

the supply has open screw terminals and 230 v on that can kill so turned the supply around so its terminals are close to the inlet and the mains wire stays short and its screw holes still matched the base then made a cover for the terminals with a wall inside between the 230 v and the 24 v side the mains wire comes in from the back and the 24 v wires go out from the front so both are never in one bunch

![power supply cover and inlet box](workflow/images/12-electronics-and-covers.png)

**Total time spent: 2h**

## December 19, 2026: box for the mains inlet

the mains wire also needs a proper place to come in so made a box with a lid for the inlet at the back right the inlet has a switch and a fuse in it so the printer can be turned off from there these covers have to be printed in v-0 filament that dosent keep burning normal pla petg and abs can burn and the inlet hole is 27.5 x 47.5 mm but that is a normal size i assumed so measure the real one first then checked the new covers with everything else at all the ends and nothing was hitting

![the inlet box at the back](workflow/images/51-inlet-box.png)

**Total time spent: 2.5h**

## December 20, 2026: 350 w supply is not enough for everything

added up the power the bed is 270 w and hotend 60 w and motors fans and boards around 40 w that is 370 w and the supply is 350 w so limited the bed to 80% in the code then it is around 316 w that is only the average the bed still turns fully on for short time but the supply paper says it can give 150% for one second so it should be ok

![the 80% limit in the code this picture is from a little later](workflow/images/37-bed-power-limit.png)

**Total time spent: 2h**

## December 20, 2026: wires fuses and earth

now the wires and fuses for each part the bed takes 11.3 a so 14 awg wire and 15 a fuse and motors get 18 awg and 7.5 a fuse and board gets 18 awg and 7.5 a fuse and inlet gets a 5 a slow fuse bcz the supply pulls a lot for a moment when it turns on also a thermal fuse under the bed so if the board fails and the bed keeps heating that one cuts it without any code and the frame base and bed plate all go to earth the black coating on the metal dosent conduct so it has to be scraped there then wrote all of this in one file with a table for every wire so i can follow it when building

![power supply and the boards on the base](workflow/images/36-supply-and-boards.png)

**Total time spent: 3h**

## December 20, 2026: where will the wires go

17 wires go to the head and they move all the time so if they are not held they will break or get stuck somewhere so put a tab on the head one on the back of the frame one on the bed and 4 anchors on the base so the wires have fixed points and hang free between them then measured how long each bunch should be the head is around 1.6 m and bed around 1.1 m and belt motors 1 to 1.2 m and z motors 0.5 to 0.7 m and y switch around 1 m and the head can be 315 mm away from the frame anchor so the loop between them has to be around 450 mm these lengths are not final will check with a string first on the real one with the head in all corners and the bed fully up and down and anything that moves needs soft silicone wire and it has to be tied at both ends so the plug never bends the wires themselves are not in the cad only the holders so i cant say yet that they dont touch anything and cost is at 49286 now and around 12600 of that is only a guess so it is very close to the limit

![the cable holders](workflow/images/19-cable-anchors.png)

**Total time spent: 2.5h**

## December 20, 2026: files for printing

made one folder for everything with cad and code and took out the whole printer as step and f3d then took out every printed part as its own stl there are 25 files and that makes 30 printed pieces the x number at the end of the name is how many to print like `rod_foot_left_x2` means print 2 then checked that all 25 are closed with no holes in the mesh and compared the size and volume of each one with the cad so nothing came out in the wrong scale then sorted what goes in which plastic the mount clip and duct in abs or asa bcz of the heat and supply cover inlet box and lid in v-0 filament and 2 front idler brackets and 4 top corner plates are metal so they have no stl and the files with `v0` in the name are the ones for the mains side so i dont print them in normal filament by mistake

![all the printed parts where they sit in the printer](workflow/images/15-all-printed-parts.png)

![the full printer from the back](workflow/images/13-rear-view.png)

**Total time spent: 3h**

## December 21, 2026: writing the klipper config

the pi runs klipper and the octopus board only does what the pi tells it so most of the code is config files with which pin is what so wrote all the pins for 5 motors 2 heaters 2 thermistors 2 fans 2 switches and the probe each motor also needs its current belt motors are 0.9 a and the z and extruder are 0.7 a and how far one turn moves it is 40 mm for the belts and 8 mm for the lead screws and nozzle travel comes from the cad x is 0 to 236.5 and y is -1.5 to 235 the extra is only to reach the switches the bed heater stops at 80% and 110 c and the hotend at 260 c and kept it slow for now 200 mm/s and 2000 acceleration bcz of the 5 teeth on the pulley and the thermistor types are the common ones i have to check them with the real parts a wrong one shows wrong temperature and can overheat all of it is in the [klipper code](code/klipper/)

![start of the config](workflow/images/20-printer-config.png)

**Total time spent: 3.5h**

## December 21, 2026: the board chip was not in the example

the board i picked has the f407 chip and the klipper example for this board dosent talk about it so took the settings from the makers own guide 8 mhz crystal and 32 kib bootloader the other chip f446 needs 12 mhz so if the wrong one is used it wont work this only goes in when the firmware is made and not in the normal config so kept these settings in their own small file and if the board that comes has the other chip then this file has to change and also the check in the firmware script

![firmware settings for the f407](workflow/images/38-firmware-settings.png)

**Total time spent: 2.5h**

## December 21, 2026: homing in the wrong order

normal homing goes x first and then y but here the probe can hit a rod holder if x goes first so made my own homing the bed goes down 5 mm then y then x then the probe goes over the middle of the bed for z the probe is not where the nozzle is so the nozzle has to stand at 96.5 and 153.3 for the probe to be exactly over the middle then found one more thing that 5 mm move was still using the old bed mesh so the bed was not moving exactly what i asked now it clears the mesh first and if only x is asked and y is not homed it does y first by itself so it cant be done wrong by mistake same for z it wont start until x and y are done

![the homing code y comes before x](workflow/images/21-homing-code.png)

**Total time spent: 3h**

## December 21, 2026: bed levelling with 2 motors

next was the bed levelling it touches the bed at 2 points left and right and turns the 2 z motors separately until both sides are within 0.02 mm and it tries 5 times if it is not after that the mesh checks 5 x 5 points but only where the probe can reach that is from x 30 to 205 and y 15 to 195 so the edges of the bed are not measured and the probe touches every point 3 times and if those are more than 0.02 mm apart it tries again and in the offline log it did the left and right points first and then started the 25 points but the bed there is pretend and perfectly flat so it dosent show how good the levelling is

![bed levelling and mesh settings](workflow/images/39-bed-levelling-config.png)

**Total time spent: 3h**

## December 22, 2026: start and end of a print

now the macros for printing the start one heats the bed and keeps the hotend at only 150 so it dosent leak then homes levels the bed with both z motors checks 25 points and then heats fully and draws 2 lines at the front and cancel does the same as end if the printer is homed and if not it only turns the heaters off and end turns off the heaters pulls the filament 2 mm goes 20 mm away from the print and parks at the back but in the end macro i had the line that turns off the x y and extruder motors but in klipper that turns off all motors so the bed motors would also lose hold removed it also made the start and end lines for orcaslicer so the slicer sends the bed and hotend temperature by itself all of these are in the [macros file](code/klipper/macros.cfg)

![the print start macro](workflow/images/22-print-start-code.png)

**Total time spent: 2.5h**

## December 23, 2026: pause resume and filament change

a long print can stop in the middle so made pause and resume also pause remembers the hotend temperature lifts the head 10 mm pulls the filament back 1 mm and parks in the corner and resume heats it again puts the filament back and goes on and the lift also had to stop at the top limit or it would give an error on a tall print also made load and unload filament and filament change and heater tuning

![pause and resume code](workflow/images/40-pause-and-resume.png)

**Total time spent: 2h**

## December 23, 2026: running klipper without a printer

there is no board yet so ran the real klipper program on my mac in offline mode with a pretend board it reads the config and a gcode file and does all the maths but nothing moves and made small gcode files to test each thing and homing went in the right order and bed levelling and mesh ran and start pause resume cancel and end all worked only the heater tuning failed but that is not a bug it needs a real heater that gets warm the board in this test is also only a stand in so the firmware is not checked by it and this is only a simulation it checks the code and the numbers it dosent prove the real printer works like the motor directions are still a guess

![klipper log of the bed levelling](workflow/images/41-bed-levelling-log.png)

**Total time spent: 2.5h**

## December 24, 2026: giving it wrong moves on purpose

the normal moves were fine so now gave it wrong moves in small files one file for each moving before homing was stopped and x to 240 and y to 240 and z to 251 were all stopped and the wrong moves were also part of the test bcz if the limits in the code are wrong the head goes into the frame each one is its own file so i can see exactly which move got stopped and the log shows it like move out of range

![klipper log stopping a move to x 240](workflow/images/23-offline-test.png)

**Total time spent: 2h**

## December 24, 2026: buttons for testing one thing at a time

when it is built i dont want to test everything at once so made macros to check one thing each like switches and probe and temperature of both heaters and each motor alone and probe height and how much it changes every time and extruder steps and a tower print to tune the pressure and the motor test also writes which way the head should move left motor alone should take it right and back and right motor alone should take it right and front so if it goes somewhere else the direction is wrong the z one moves the left side 1 mm down then waits and then the right side these moves work without homing so after each one it forgets the position or the printer would think it knows where it is and the extruder one pushes 100 mm and i type how much really went in and it gives the new number if the number is below 70 or above 130 it changes nothing bcz then something else is wrong and ran these in the offline test also and they gave no error but the real use is only when the printer is there these are in the [calibration file](code/klipper/calibration.cfg)

![the motor test macros](workflow/images/24-motor-test-code.png)

**Total time spent: 3h**

## December 24, 2026: script for making the firmware

3 small scripts so i dont have to do it by hand every time one sends the code from my mac to the pi and one makes the firmware on the pi and stops if the settings are not for the f407 then tested the firmware one with a fake compiler and the sending one is not tested at all there is no pi so the real firmware is still not made

![part of the firmware script](workflow/images/42-firmware-script.png)

**Total time spent: 2h**

## December 25, 2026: install script was going to delete the calibration

the third script puts the config in place and finds the board id by itself but this one was risky bcz klipper saves the calibration inside the same config file so if i copy a new one all of it is gone now it makes a backup folder with the date first and dosent overwrite a file that has saved calibration unless i tell it to also if it finds no board or more than one it dosent guess it just says how many it found and leaves the id empty then tested it with a fake folder and when the parts come the order is put the os on the sd card then send the code then make the firmware and put it on the board with a sd card and then run the install one

![part of the install script that keeps the backup](workflow/images/25-install-script.png)

**Total time spent: 2.5h**

## December 25, 2026: octopus board was not in cirkit

started the wiring in cirkit designer searched for every part one by one the exact supply and the limit switches were there and the pi also and similar ones for the motors bed hotend and fans but the octopus board was not in the library so made it as a custom part used the top view of the board from my cad as the picture it was too dark so made it brighter and wrote the plug names on it

![searched octopus and got everything else](workflow/images/wiring/01-parts-search.jpg)

**Total time spent: 2h**

## December 25, 2026: 48 pins on the octopus board

the board was in cirkit now so put 48 pins on it from the official pinout but had to be careful with the plus and minus and the order of the motor pins bcz if one is wrong here then the real wiring will also be wrong went over every plug again after importing to see that each dot is on the right pin and two pictures from the maker dont even agree on one pin of the switch plug one says 5 v and the other shows 3.3 v so i leave that pin empty the switch dosent need it and size came 163 x 101 mm so it is close to the real board

![octopus imported with its pins](workflow/images/wiring/02-octopus-imported.jpg)

![octopus board with its pins](workflow/images/wiring/14-board-labels.jpg)

**Total time spent: 2h**

## December 26, 2026: putting all the parts and making 4 more

the supply and the limit switches in the library were the exact ones i need for the rest took similar ones and changed the names so the picture can be a little different but the wires are the same but 4 things were not there how i wanted so made them also they are the inlet with fuse and switch and the 3 fuses together for bed motors and board and the thermal fuse and the earth points for frame base and bed plate each one needs a picture and size and pins in the right place same as the octopus one then joined one wire first to see how it works clicking a pin only selects it you have to drag from pin to pin also one drop didnt look like it worked so did it again and then there were 2 octopus boards one was sitting outside the view so deleted it

![parts from the library just dropped in](workflow/images/wiring/05-library-parts.jpg)

![the inlet i made](workflow/images/wiring/06-fused-inlet-part.jpg)

![all my parts and the first wire](workflow/images/wiring/08-first-test-wire.jpg)

**Total time spent: 2.5h**

## December 26, 2026: full wiring and wrong motor pictures

planned all the wires so none is on top of another they only cross and gave every type its own colour red for plus black for minus green for earth and yellow for the switch signal the power goes from the wall to the inlet with fuse and switch to the 24 v supply and then to 3 fuses 15 a for the bed 7.5 a for the motors and 7.5 a for the board and the bed also has the thermal fuse in its plus wire and the frame base and bed plate all go to earth then the signal side 5 motors with 4 wires each both heaters both thermistors both fans 2 switches the probe and the pi the first full one was 20 parts and 60 wires but all 5 motors had a picture of a gear extruder and the names were too small to read changed them to normal nema 17 and made the names bigger

![first one with wrong motor pictures](workflow/images/wiring/09-first-full-wiring.jpg)

![motors after fixing](workflow/images/wiring/13-motors.jpg)

![power side](workflow/images/wiring/11-power-side.jpg)

**Total time spent: 2.5h**

## December 27, 2026: page reloaded and the whole diagram was gone

was checking the wires and the page reloaded by itself and everything was gone it was not saved and there was no recovery copy but the wire list was still there on my mac so put one of each part again and made the full thing from that list 20 parts and 60 wires again and this time kept a backup also the free account can only save public projects so didnt save it there downloaded the file and kept it in the folder then opened up the downloaded file and compared it with the wire list to be sure it is the finished one and not broken all 60 wires were in it and there was also an older file from before the wiring was done with the same name so have to be careful to use the one in the project folder it is this [cirkit file](workflow/wiring/fdm-wiring.ckt)

![final one 20 parts and 60 wires](workflow/images/wiring/10-full-wiring.jpg)

**Total time spent: 3h**

## December 27, 2026: checking all 60 wires

checked every wire with the wire list and the pins with the code all 60 were right but the octopus manual said the probe pin needs a pull down so changed `PB7` to `~PB7` in the code and ran the offline test again the switches are wired so that a broken wire looks same as a pressed switch so homing stops and dosent keep pushing

![the probe pin after the change](workflow/images/43-probe-pin.png)

**Total time spent: 2h**

## December 28, 2026: steps for the first power on

the wiring was checked so now the steps for turning it on motor makers use different wire colours so the colours in the diagram cant be trusted for the real motor have to find the 2 coil pairs with a meter first also wrote the full steps for the first power on first with a meter and no power check earth and that nothing is shorted and the bed should read around 2.1 ohm and the hotend around 9.6 ohm and then only the supply and check 24 v on all 3 pairs and then the board without drivers and heaters and then one thing at a time switches probe motors hotend and bed **before power on: set the supply to 230 v and check the motor coil pairs with a meter and never plug or unplug a motor when power is on**

![board and sensors](workflow/images/wiring/12-board-and-sensors.jpg)

**Total time spent: 3h**

## December 29, 2026: the probe was the wrong type

before making the parts list had to settle the probe the makers own papers dont agree the manual says npn type works with a 4.7k resistor and their faq says this board only takes pnp and the one i had pl-05nb looks like npn so looked for a pnp one and changed to sn04-p it works from 10 to 30 v so 24 v is fine and it is 132 instead of 899 then went through the manual again to see if the code has to change the pin reads high when the probe gives a signal so with the pull down it is already right and the code stays the same and with this probe the resistor has to go bcz it would keep the signal on all the time so removed it from the wiring notes the wire list and the cirkit file now it is 58 wires and not 60 the pictures in the last entries still have it and i havent opened the cirkit file again after removing it and one bad thing if the probe wire breaks it looks same as no metal so the bed wont stop so it has to be tested every time i touch those wires first with nothing near it and then with metal under it

![sn04-p on the shop page](workflow/images/32-probe-shop-page.jpg)

**Total time spent:2.5h**

## December 29, 2026: checking the electronics in shops

started with the shop pages bcz the old list had many guessed prices so opened them one by one and checked price and stock and if it has tax in it or not i tried to check all links together first and almost every one failed the shops were fine the list file had a hidden character at the end of each link for the electronics the pi zero 2 w is out almost everywhere robu is saying april so took the one with header for 2869 and drivers are 449 each and not 485 also many small things were only one line with a guess in the old list like fuses and wiring so split them and found real pages for the fuse holders blade fuses t nuts bolts and the mains cord

![pi with header is in stock](workflow/images/33-pi-shop-page.jpg)

**Total time spent: 2h**

## December 30, 2026: frame parts and rails and now it is over 50k

next were the frame and motion parts the old plan was 8 bars of 1 m extrusion but the saw also eats some length so the cuts dont fit now it is 5 of 500 mm 2 of 1500 mm and 2 of 1000 mm and the lead screw is 400 mm bcz nobody has 350 so have to cut it and the pulleys are 99 each and not the 150 i guessed now the list is 50 lines and 48430 rupees without shipping and filament 39 lines are checked on the shop page and 11 are still guess that is 5880 for things like screws wires and cutting the metal plates but the problem now is the mgn12h carriage no shop has it alone in stock one site was showing it in search but when i opened the page it was out of stock so there were 2 ways robokits takes pre order for 573 each but it dosent say when it will come and their rail kit takes 45 days and electronicscomp has rail and carriage sets in stock but it is around 3580 more so took the sets 2 of 0.5 m and 1 of 1 m so the total is 52011 now and that is 2011 over the 50k limit each set gives one 330 mm piece the carriage has to stay off the rail while cutting and it also cant slide off the open end or the balls fall out around 670 mm of the long one is left as spare then changed the list and added everything again and made the order of buying only 1 octopus board and 2 of each rail set are left so those have to be ordered first then the rest shop by shop and nothing is ordered or printed yet so all of this is still only on the screen the full list is the [parts list](BOM.csv)

![0.5 m rail set only 2 left](workflow/images/34-rail-shop-page.jpg)

**Total time spent: 2h**
