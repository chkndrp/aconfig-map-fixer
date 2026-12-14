# AConfig map fixer
Simple flashable script to fix AConfig maps after testing DSUs.

In my case, testing an Android 16 DSU on Android 15 ROM caused the permission
controller to crash every time.
```
java.lang.IllegalStateException: android.permission.RANGING not defined by platform 
```

This should fix the issue, and should also work for future Android versions,
where similar phenomenon happens.

## How it works
The `/metadata/aconfig/maps` directory is renamed to `/metadata/aconfig/maps.bak`,
and system recreates the main `maps` diectory on next boot.

This can be done even without this flashable script, but i made it for convenience

## But what do i do with locked bootloader?
There's probably nothing that can be done that i can think of. 

The metadata partition is not accessible from android even with `adb` permissions,
you should probably backup all of your data, and factory reset the device.

## How do i build this from source? 
Just run the build script at the root of the repo. The minimum requirement for this is `~python3.10`:

```shell 
python build.py 
``` 
```shell
# Created /home/user/module/build/aconfig-map-fixer-x.x.zip
# Created /home/user/module/build/aconfig-map-fixer.zip (for permalink purposes)
```

## Installation
- [Download module archive from releases](https://github.com/chkndrp/aconfig-map-fixer/releases/latest/download/aconfig-map-fixer.zip). There is also a [mirror at SourceForge](https://sourceforge.net/projects/aconfig-map-fixer/files)
- Flash it in any superuser manager

[![GitHub Releases](https://img.shields.io/github/downloads/chkndrp/aconfig-map-fixer/total?style=flat&logo=github&labelColor=black&color=black)](https://github.com/chkndrp/aconfig-map-fixer/releases) [![SourceForge Downloads](https://img.shields.io/sourceforge/dt/aconfig-map-fixer?style=flat&logo=sourceforge&labelColor=black&color=black)](https://sourceforge.net/projects/aconfig-map-fixer/files)

## Requirements
- Magisk 20.4+
- or any KernelSU/APatch/FKM version
