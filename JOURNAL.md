---
title: "FPGA Vr headser"
author: "Joseph"
description: "A fpga powered vr headset"
created_at: "2026-09-11"
---



# September 10

My goal with this session is to do substantial research about exactly how to implement my ideas. The idea behind this project is to use an FPGA to take an input from a computer(Or have the "input" preprogrammed honestly I want it to be both). I will also have a RP2040 to handle usb inputs and various other background tasks I don't know enough about VR to understand. I am not sure how difficult it is to read/interpret outputs from an IMU so that is another reason for possibly using a RP2040 in addition to a FPGA. I will be structuring the project in a more specific way than I have in the past. This time I have a research folder with a [Resources.md](Research/Resources.md) ![Basic schematic](JournalPictures/9.10InitialSchem.png). Another part of the project that I am not completely sure about is how to go from a 2D image to a 180 at least projection. I did some research into the sterographic photography. The problem with this is I still don't know exactly what I need to do. The reason I am being so broad with my research right now is that I want to get a good base for everything else that I need to do. After doing some more general research I am going to work on the schematic itself. ![Schematic Later](JournalPictures/9.10SchemLater.png). Another thing I need to take into account is, I need to a way to go from a hdmi input. When I was first researching it I originally thought that a TMDS encoder would work. However when I looked into it further I found that FRL is what HDMI 2.1 and beyond uses. I will probably have to account for that in the project. The problem is that, since this is an open source project I probably cannot use the FRL encoders. I will have to use a TMDS encoder as I found later.

- Recording link
https://lapse.hackclub.com/timelapse/FKwI7hJ7bjrV


**Total time spent: 1.57 hours**

# September 11

I found out about a project that should help with reverse engineering the TDMS signals from the input HDMI port (Get rid of anything after 4 mins). There will be lots of struggle with this part of the project I am predicting. I first struggled with trying to find a good example circuit doing exactly what I was trying to do. ![HDMI](JournalPictures/9.11HDMIPort.png) I think that the verilog core generator for this should help tremendously with this. I also started to look at screens that would fit this application. I think that the minimum screen size for this would have to be 7 inches. The difficult thing is (Get rid of one at 59). I think that trying to split the screen in half and try to display slightly different images would be fairly difficult. As I was doing this I was also working on the Schematic I went through several iterations. Right now I think that it is incredibly flawed. ![Schematic](JournalPictures/9.11Schematic.png) and ![Schematic2](JournalPictures/9.11Schematic2.png).![alt text](image.png). This is the screen I was thinking about using for the VR headset. Overall, next time I need to investigate how I go from a 2D image to a sterographic image. I also need to try to fix the schematic.

Recording Links:
https://lapse.hackclub.com/timelapse/Nl5tw-8nKy2M
and hackatime

**Total Time Spent: 1.21 hours**

# September 14

I decided to work a little bit on the verilog part of the project a little bit. This should help me figure out exactly what to do. I still need to figure out exactly what I am trying to do. I decided to use AI this time to try to figure out exactly what I need to do. I am using it to mostly figure out if the way that I am doing my HDMI is accurate. I really don't think that it is anywhere close to being done. I also looked more closely and I found that I need to eventually set up how the FPGA is going to use memory. I was going to have it share the same memory as the RP2040. I really don't think that it will work properly though. Along with this I also decided to try to look for some screens so that I could figure out exactly how many io pins I would need from the FPGA for all of this to work. [These](https://www.displaymodule.com/products/1-39-inch-round-amoled-display-400x400-16-7m-colors-with-mipi) are the specific screens that I think would work. I would just need to find the footprints for it. Another thing that I decided to do is I decided to is to breakout the IO pins of both the RP2040 and the FPGA. I decided to do this because this will be a quite a unique PCB anyway so I think that even if this does not work it would still be work it to maybe try to bodge it. I also decided to start to add the displays to the mix. The thing is, for the vendor that I found I only found a pinout for a 24 pin variant. The problem is that the 24 pin variant of the screen is currently out of stock. The hope is that I will be able to find the alternative 20 pin pinout diagram so that I can use that. Or if the newer displays could come back which would also be nice.![alt text](image.png) this is an image of the screen that I intend on using.  There is alot more work to. I am very confident that I miswired something. ![LastestSChem](JournalPictures/9.14LaterSchem.png). I will be checking if this is nearly enough for this to work. In addition to all of this I also work more on the HDL portion. I will probably be spending a fair amount of time just trying to figure out how all of this works. I started with basic math pretty much. The hope is that it will not be this way soon.

Recording Links:
https://lapse.hackclub.com/timelapse/a-z0Tn7CU--3

**Total Time Spent: 1.01 hours**

 # October 6

I used AI try to talk through ideas on how to exactly calculate how I would try to go from an hdmi inputed image to a somewhat 3D scene. From this I found out that I am missing a very important part of the schematic that I have neglected. I need to add somekind of ram so that the framebuffer can work. I would prefer to use something other than flash memory since from what I know flash memory tends to "burn out" after awhile. For 1 frame on 2 400x400 screens it would take 7.68MB approximately assuming 24 byte colors. [This](Research/Datasheets/MT48LC%2032M16A2,64M8A2,128M4A2.pdf) is the datasheet for the memory module that I plan on using for this project. I have honestly never worked with this before so I have no idea what I am doing. I problem that I ran into once I started to work on this was that I think that I was missing some of the pins that were mentioned in the datasheet. The good thing is that the datasheet also mentions specific acronym that denotes that "global" is. I will need to check exactly whether the fpga I chose has a global output or not.

I ended up deciding to go a different route because I was running out of pins to actually drive the 512mb psram module on my FPGA. This project is going to end up taking much longer than I anticipated and I thought it would be a very long time. 

I also wanted to finish up the schematic as a whole so I could start working on firmware. ![draft1](JournalPictures/10.6Draft1.png)
This is what the schematic looks like right now. I feel like I have done. I have a feeling that I will need to revise and redo some of the parts of the schematic several times. Regardless I think that this has been a fairly productive week(Spend too much between doing hack club stuff.)

Recording links:
https://lapse.hackclub.com/timelapse/dr0Yxb4Lc5bN
https://lapse.hackclub.com/timelapse/Ehrlwq-v5rRJ
https://lapse.hackclub.com/timelapse/kY6nB22MeFRg

**Total Time Spent: 1.9 hours**

# Oct 21: More Firmware

I really haven't been getting a lot of time to work on these things lately. I worked on getting more of the firmware for the FPGA setup. To my knowledge here is what I need to do: Split the input image down the middle and split it between 2 400x400 displays(12 bit colors). I also need to apply a barrel distortion thing to the image(It is basically a fish eye lens). I will also need to deal with some other stuff with the RP2040. Namely getting the IMU to work. I pretty much AI generated some drivers for it. For now I want the input to be comming in from outside via the HDMI input. Laster on I think it would be cool for it to be more self contained. but that is definitely for later on.

Recording Links:
https://lapse.hackclub.com/timelapse/MS8JdOkGMagv

**Total Time Spent: 0.76 hours**

# Nov 3: TMDS encoder work
I mostly worked on getting the TMDS encoder to work like last time. I have no idea what I am doing in verilog to be honest so it is taking ahwhile to get it all done. There is not alot to say for this other than that to be honest. After I finish this I need to work on the PCB and the 3d CAD part of it. I think that utilizing the RP2040 will take ahwile. I also need to add some header pins to the some of the FPGA pins so that I can bodge it on if I need to later on.

Recording Links:
https://lapse.hackclub.com/timelapse/8gPLSjVFVQNA
https://lapse.hackclub.com/timelapse/nOFOjftZjut-

**Total Time spend: 0.75**

# Dec 19: Finishing Schematic.

I worked on finishing up the schematic. As far as I know there is no more work to be done on the schematic by itself. I have it set up so I can use Adafruit SHARP displays ![SHARPDisplay](JournalPictures/12.19.png), ![SHARPDisplay](JournalPictures/12.191.png) instead of the original rounded displays. I also added a symbol for a normal Raspberry pi pico along with a Tang Nano 20K. I just want to make sure tht this idea can still kinda work even if using the integrated MCU and the FPGA doesn't work out.  ![SHARPDisplay](JournalPictures/12.192.png). Next I am going to work on the PCB itself. I do not know if I can get this to work with 2 layers. I think the firmware is set enough so that with what I have right now I can move on the pcb design.

**Total Time spent: 1.23**

Recording Links:
https://lapse.hackclub.com/timelapse/icLGiHcEFqh7


