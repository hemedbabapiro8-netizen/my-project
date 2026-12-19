
#!/data/data/com.termux/files/usr/bin/bash

set -e

echo "================================"
echo " BEDROCKPY TERMUX KURULUM"
echo "================================"

pkg update -y
pkg upgrade -y

pkg install python git nano -y

pip install bedrockpy

cat > main.py <<'PY'
import asyncio
import threading
from bedrock.server import Server

app = Server()

HEDEF = "@a"
SANIYE = 0.01
calisiyor = False
bagli = False
hata_sayaci = 0
MAX_HATA = 10
main_loop = None

# ==================== 128 KAOTİK KOMUT (minecart/rail_offset YOK) ====================
komutlar = [
    # ===== BÖLÜM 1: KAFA KAOSU (30) =====
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=math.sin(q.life_time*300)*360;" chaos:headx1',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_y=math.cos(q.life_time*350)*360;" chaos:heady1',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_z=math.sin(q.life_time*400)*360;" chaos:headz1',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=q.life_time*720;v.head_rotation_y=q.life_time*900;" chaos:headspin',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_position_y=math.sin(q.life_time*200)*20;" chaos:headpos1',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_position_y=math.abs(math.sin(q.life_time*150))*50;" chaos:headpos2',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_scale=math.abs(math.sin(q.life_time*250))*5+0.1;" chaos:headscale1',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_scale=math.random(0.1,10);" chaos:headscale2',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=math.sin(q.life_time*600)*720;v.head_rotation_z=math.cos(q.life_time*600)*720;" chaos:headxz',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_y=q.life_time*1800;" chaos:headfast',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_position_y=math.sin(q.life_time*500)*100;v.head_rotation_x=math.cos(q.life_time*300)*360;" chaos:headcombo1',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_scale=math.sin(q.life_time*400)*10+10;v.head_rotation_z=q.life_time*900;" chaos:headcombo2',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=math.random(0,3600);v.head_rotation_y=math.random(0,3600);v.head_rotation_z=math.random(0,3600);" chaos:headrand',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_position_y=q.life_time*50;" chaos:headrise',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_position_y=-q.life_time*50;" chaos:headfall',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=math.sin(q.life_time*1000)*360;v.head_scale=3;" chaos:headvibrate',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_z=math.sin(q.life_time*200)*90;" chaos:headtilt',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=math.cos(q.life_time*180)*45;v.head_rotation_y=math.sin(q.life_time*180)*45;" chaos:headnod',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_scale=math.abs(math.cos(q.life_time*300))*8+0.1;v.head_rotation_y=q.life_time*600;" chaos:headpulse',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=q.life_time*3600;v.head_rotation_y=q.life_time*3600;" chaos:headturbo',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_position_y=math.sin(q.life_time*800)*50;v.head_scale=math.abs(math.cos(q.life_time*400))*5+0.1;" chaos:headwave',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=90;v.head_rotation_z=90;" chaos:headfixed',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=math.sin(q.life_time*50)*180;v.head_position_y=math.cos(q.life_time*50)*20;" chaos:headslow',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_scale=0.1;" chaos:headtiny',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_scale=20;" chaos:headgiant',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=math.sin(q.life_time*1500)*1080;v.head_rotation_y=math.cos(q.life_time*1500)*1080;" chaos:headmad',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_position_y=math.abs(math.sin(q.life_time*100))*200;" chaos:headbounce',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_scale=math.sin(q.life_time*600)*50+51;" chaos:headmax',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=q.life_time*10000;v.head_rotation_y=q.life_time*10000;v.head_rotation_z=q.life_time*10000;" chaos:headinfinite',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=math.sin(q.life_time*700)*360;v.head_position_y=math.cos(q.life_time*700)*30;v.head_scale=2;" chaos:headfinal',

    # ===== BÖLÜM 2: VÜCUT KAOSU (30) =====
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=math.sin(q.life_time*300)*360;" chaos:bodyx1',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_y=math.cos(q.life_time*350)*360;" chaos:bodyy1',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=q.life_time*720;v.attack_body_rot_y=q.life_time*900;" chaos:bodyspin',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.scale=math.abs(math.sin(q.life_time*200))*5+0.1;" chaos:bodyscale1',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.scale=math.random(0.1,10);" chaos:bodyscale2',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=math.sin(q.life_time*500)*720;v.attack_body_rot_y=math.cos(q.life_time*500)*720;" chaos:bodycombo1',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.scale=math.sin(q.life_time*300)*8+9;v.attack_body_rot_x=q.life_time*600;" chaos:bodycombo2',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=math.random(0,3600);v.attack_body_rot_y=math.random(0,3600);" chaos:bodyrand',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=90;v.attack_body_rot_y=0;" chaos:bodyfixedx',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=0;v.attack_body_rot_y=90;" chaos:bodyfixedy',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.scale=0.1;" chaos:bodytiny',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.scale=20;" chaos:bodygiant',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=q.life_time*3600;v.attack_body_rot_y=q.life_time*3600;" chaos:bodyturbo',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=math.sin(q.life_time*1000)*1080;v.attack_body_rot_y=math.cos(q.life_time*1000)*1080;" chaos:bodymad',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.scale=math.abs(math.cos(q.life_time*400))*10+0.1;v.attack_body_rot_y=q.life_time*500;" chaos:bodypulse',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=math.sin(q.life_time*80)*180;v.attack_body_rot_y=math.cos(q.life_time*80)*180;" chaos:bodyslow',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.scale=math.sin(q.life_time*600)*50+51;v.attack_body_rot_x=q.life_time*300;" chaos:bodymax',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.scale=1;v.attack_body_rot_x=0;v.attack_body_rot_y=0;" chaos:bodyreset',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=math.sin(q.life_time*2000)*360;v.attack_body_rot_y=math.cos(q.life_time*2000)*360;" chaos:bodyvibrate',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.scale=math.abs(math.sin(q.life_time*1000))*15+0.1;" chaos:bodyflip',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=math.sin(q.life_time*120)*360;v.scale=math.cos(q.life_time*120)*3+4;" chaos:bodywave',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_y=math.sin(q.life_time*250)*90;" chaos:bodytilt',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=q.life_time*10000;v.attack_body_rot_y=q.life_time*10000;" chaos:bodyinfinite',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.scale=math.random(0.1,50);" chaos:bodyrandscale',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=math.sin(q.life_time*1500)*720;v.attack_body_rot_y=math.cos(q.life_time*1500)*720;v.scale=5;" chaos:bodyfinal1',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=math.cos(q.life_time*800)*360;v.scale=math.abs(math.sin(q.life_time*800))*20+0.1;" chaos:bodyfinal2',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=q.life_time*1800;v.attack_body_rot_y=q.life_time*2400;v.scale=math.sin(q.life_time*400)*10+11;" chaos:bodyfinal3',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.scale=math.abs(math.cos(q.life_time*900))*30+0.1;v.attack_body_rot_x=math.sin(q.life_time*900)*1080;" chaos:bodyfinal4',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_y=q.life_time*5000;v.scale=0.5;" chaos:bodyfinal5',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=math.random(0,7200);v.attack_body_rot_y=math.random(0,7200);v.scale=math.random(0.1,20);" chaos:bodyfinal6',

    # ===== BÖLÜM 3: KOL KAOSU (20) =====
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_x=math.sin(q.life_time*300)*360;" chaos:rarmx1',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.left_arm_rot_x=math.cos(q.life_time*320)*360;" chaos:larmx1',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_y=math.sin(q.life_time*400)*360;" chaos:rarmy1',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.left_arm_rot_z=math.cos(q.life_time*420)*360;" chaos:larmz1',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_x=q.life_time*720;v.left_arm_rot_x=-q.life_time*720;" chaos:armspin',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_x=math.sin(q.life_time*500)*720;v.left_arm_rot_x=math.cos(q.life_time*500)*720;" chaos:armcombo1',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_y=math.random(0,3600);v.left_arm_rot_z=math.random(0,3600);" chaos:armrand',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_x=90;v.left_arm_rot_x=90;" chaos:armfixed',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_x=q.life_time*3600;v.left_arm_rot_x=q.life_time*3600;" chaos:armturbo',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_x=math.sin(q.life_time*1000)*1080;v.left_arm_rot_x=math.cos(q.life_time*1000)*1080;" chaos:armmad',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_x=math.sin(q.life_time*100)*180;v.left_arm_rot_x=math.cos(q.life_time*100)*180;" chaos:armslow',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_y=q.life_time*900;v.left_arm_rot_z=q.life_time*900;" chaos:army1',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_x=math.sin(q.life_time*2000)*360;v.left_arm_rot_x=math.cos(q.life_time*2000)*360;" chaos:armvibrate',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_x=math.sin(q.life_time*150)*360;v.right_arm_rot_y=math.cos(q.life_time*150)*360;" chaos:armwave',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.left_arm_rot_x=math.sin(q.life_time*250)*360;v.left_arm_rot_z=math.cos(q.life_time*250)*360;" chaos:armwave2',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_x=q.life_time*10000;v.left_arm_rot_x=q.life_time*10000;" chaos:arminfinite',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_x=math.random(0,7200);v.left_arm_rot_x=math.random(0,7200);v.right_arm_rot_y=math.random(0,7200);" chaos:armfinal1',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_x=math.sin(q.life_time*800)*720;v.left_arm_rot_x=math.cos(q.life_time*800)*720;v.right_arm_rot_y=math.sin(q.life_time*800)*360;" chaos:armfinal2',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_x=q.life_time*1800;v.left_arm_rot_z=q.life_time*1800;" chaos:armfinal3',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_x=math.sin(q.life_time*600)*1080;v.left_arm_rot_x=math.cos(q.life_time*600)*1080;" chaos:armfinal4',

    # ===== BÖLÜM 4: BACAK KAOSU (15) =====
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=math.sin(q.life_time*350)*360;" chaos:legx1',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_z=math.cos(q.life_time*380)*360;" chaos:legz1',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=q.life_time*720;" chaos:legspin',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=math.sin(q.life_time*500)*720;v.leg_rot_z=math.cos(q.life_time*500)*720;" chaos:legcombo1',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=math.random(0,3600);v.leg_rot_z=math.random(0,3600);" chaos:legrand',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=90;v.leg_rot_z=90;" chaos:legfixed',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=q.life_time*3600;v.leg_rot_z=q.life_time*3600;" chaos:legturbo',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=math.sin(q.life_time*1000)*1080;v.leg_rot_z=math.cos(q.life_time*1000)*1080;" chaos:legmad',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=math.sin(q.life_time*100)*180;v.leg_rot_z=math.cos(q.life_time*100)*180;" chaos:legslow',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=math.sin(q.life_time*2000)*360;v.leg_rot_z=math.cos(q.life_time*2000)*360;" chaos:legvibrate',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=math.sin(q.life_time*150)*360;v.leg_rot_z=math.cos(q.life_time*150)*360;" chaos:legwave',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=q.life_time*10000;v.leg_rot_z=q.life_time*10000;" chaos:leginfinite',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=math.random(0,7200);v.leg_rot_z=math.random(0,7200);" chaos:legfinal1',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=math.sin(q.life_time*800)*720;v.leg_rot_z=math.cos(q.life_time*800)*720;" chaos:legfinal2',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=q.life_time*1800;v.leg_rot_z=q.life_time*2400;" chaos:legfinal3',

    # ===== BÖLÜM 5: KÖK / SETUP KAOSU (15) =====
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_pitch=math.sin(q.life_time*300)*90;" chaos:rootx1',
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_roll=math.cos(q.life_time*350)*90;" chaos:rootz1',
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_pitch=q.life_time*360;" chaos:rootspin',
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_pitch=math.sin(q.life_time*500)*180;v.clamped_roll=math.cos(q.life_time*500)*180;" chaos:rootcombo1',
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_pitch=math.random(-360,360);v.clamped_roll=math.random(-360,360);" chaos:rootrand',
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_pitch=90;v.clamped_roll=0;" chaos:rootfixed',
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_pitch=q.life_time*3600;v.clamped_roll=q.life_time*3600;" chaos:rootturbo',
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_pitch=math.sin(q.life_time*1000)*720;v.clamped_roll=math.cos(q.life_time*1000)*720;" chaos:rootmad',
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_pitch=math.sin(q.life_time*100)*90;v.clamped_roll=math.cos(q.life_time*100)*90;" chaos:rootslow',
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_pitch=math.sin(q.life_time*2000)*360;v.clamped_roll=math.cos(q.life_time*2000)*360;" chaos:rootvibrate',
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_pitch=q.life_time*10000;v.clamped_roll=q.life_time*10000;" chaos:rootinfinite',
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_pitch=math.random(-720,720);v.clamped_roll=math.random(-720,720);" chaos:rootfinal1',
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_pitch=math.sin(q.life_time*800)*360;v.clamped_roll=math.cos(q.life_time*800)*360;" chaos:rootfinal2',
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_pitch=q.life_time*1800;v.clamped_roll=q.life_time*2400;" chaos:rootfinal3',
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_pitch=math.sin(q.life_time*600)*540;v.clamped_roll=math.cos(q.life_time*600)*540;" chaos:rootfinal4',

    # ===== BÖLÜM 6: SPAZME / TİTREŞİM (8) =====
    'playanimation {hedef} animation.wolf.shaking none 0 "v.body_rot_z=math.sin(q.life_time*5000)*720;" chaos:spazm1',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.body_rot_z=math.random(-360,360);" chaos:spazm2',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_x=math.sin(q.life_time*5000)*720;v.attack_body_rot_y=math.cos(q.life_time*5000)*720;" chaos:spazm3',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=math.sin(q.life_time*5000)*720;v.head_rotation_y=math.cos(q.life_time*5000)*720;" chaos:spazm4',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=math.sin(q.life_time*5000)*720;v.leg_rot_z=math.cos(q.life_time*5000)*720;" chaos:spazm5',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.right_arm_rot_x=math.sin(q.life_time*5000)*720;v.left_arm_rot_x=math.cos(q.life_time*5000)*720;" chaos:spazm6',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.scale=math.random(0.1,10);" chaos:spazm7',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_scale=math.random(0.1,10);" chaos:spazm8',

    # ===== BÖLÜM 7: SON KAOS (10) =====
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_y=math.sin(q.life_time*500)*720;v.attack_body_rot_x=math.cos(q.life_time*450)*720;" chaos:final1',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.scale=math.sin(q.life_time*1000)*50+51;v.attack_body_rot_x=q.life_time*3600;v.attack_body_rot_y=q.life_time*3600;" chaos:final2',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=q.life_time*7200;v.head_rotation_y=q.life_time*7200;v.head_rotation_z=q.life_time*7200;" chaos:final3',
    'playanimation {hedef} animation.wolf.shaking none 0 "v.body_rot_z=math.sin(q.life_time*1000)*1080;v.right_arm_rot_x=q.life_time*3600;v.left_arm_rot_z=q.life_time*3600;" chaos:final4',
    'playanimation {hedef} animation.player.riding.legs none 0 "v.leg_rot_x=q.life_time*7200;v.leg_rot_z=q.life_time*7200;" chaos:final5',
    'playanimation {hedef} animation.ender_dragon.setup none 0 "v.clamped_pitch=q.life_time*7200;v.clamped_roll=q.life_time*7200;" chaos:final6',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.scale=math.random(0.1,100);v.attack_body_rot_x=math.random(0,7200);v.attack_body_rot_y=math.random(0,7200);" chaos:final7',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=math.random(0,7200);v.head_rotation_y=math.random(0,7200);v.head_rotation_z=math.random(0,7200);v.head_scale=math.random(0.1,50);" chaos:final8',
    'playanimation {hedef} animation.player.attack.rotations none 0 "v.attack_body_rot_y=q.life_time*10000;v.attack_body_rot_x=q.life_time*10000;v.scale=0.5;" chaos:final9',
    'playanimation {hedef} animation.ender_dragon.neck_head_movement none 0 "v.head_rotation_x=math.sin(q.life_time*3000)*1080;v.head_position_y=math.cos(q.life_time*3000)*30;" chaos:final10',
]
# =================================================================================


def ayar_yazdir():
    print("\n" + "=" * 55)
    print(f"🎯 Hedef: {HEDEF}")
    print(f"⏱️ Süre: {SANIYE}s ({int(SANIYE*1000)}ms)")
    print(f"📋 Komut sayısı: {len(komutlar)}")
    print("=" * 55)


def terminal_dinleyici():
    global HEDEF, SANIYE, calisiyor

    while True:
        try:
            komut = input("> ").strip()
        except (EOFError, KeyboardInterrupt):
            break
        if not komut:
            continue

        parcalar = komut.split(" ", 1)
        anahtar = parcalar[0].lower()
        arg = parcalar[1] if len(parcalar) > 1 else ""

        if anahtar == "baslat":
            if not bagli:
                print("⚠️ Önce oyunda /connect localhost:6464 yap.")
                continue
            if calisiyor:
                print("⚠️ Zaten çalışıyor. Önce 'durdur'.")
                continue
            calisiyor = True
            main_loop.call_soon_threadsafe(
                lambda: asyncio.create_task(oynat_loop())
            )
            print("▶️ Başlatıldı.")

        elif anahtar == "durdur":
            if not calisiyor:
                print("⚠️ Zaten durmuş.")
                continue
            calisiyor = False
            print("⏹️ Durduruldu.")

        elif anahtar == "hedef":
            if not arg:
                print("⚠️ Kullanım: hedef <isim>")
                continue
            if arg.startswith("@") or "[" in arg:
                HEDEF = arg
            else:
                HEDEF = f"@a[name={arg}]"
            print(f"✅ Hedef: {HEDEF}")

        elif anahtar == "sure":
            if not arg:
                print("⚠️ Kullanım: sure <saniye>   (örn: 0.01 = 10ms)")
                continue
            try:
                SANIYE = float(arg)
            except ValueError:
                print("⚠️ Geçersiz sayı.")
                continue
            print(f"✅ Süre: {SANIYE}s ({int(SANIYE*1000)}ms)")

        elif anahtar == "bilgi":
            ayar_yazdir()

        elif anahtar in ("cikis", "exit", "quit"):
            print("👋 Çıkılıyor...")
            calisiyor = False
            main_loop.call_soon_threadsafe(main_loop.stop)
            break

        else:
            print("❓ Komutlar: baslat | durdur | hedef <isim> | sure <sn> | bilgi | cikis")


@app.server_event
async def ready(ctx):
    print(f"✅ Sunucu hazır: {ctx.host}:{ctx.port}")
    print("💡 Terminal: baslat | durdur | hedef <isim> | sure <sn> | bilgi | cikis")
    ayar_yazdir()


@app.server_event
async def connect(ctx):
    global bagli, hata_sayaci
    bagli = True
    hata_sayaci = 0
    print("🔗 İstemci bağlandı.")


@app.server_event
async def disconnect(ctx):
    global bagli
    bagli = False
    print("❌ İstemci ayrıldı.")


async def oynat_loop():
    global calisiyor, bagli, hata_sayaci

    if not bagli:
        print("⚠️ Bağlı istemci yok.")
        calisiyor = False
        return

    print(f"🔄 KAOS döngüsü başladı | Hedef: {HEDEF} | Süre: {SANIYE}s | {len(komutlar)} komut")

    while calisiyor:
        for sablon in komutlar:
            if not calisiyor or not bagli:
                break

            komut = sablon.format(hedef=HEDEF)
            try:
                await app.run(komut, wait=False)
                hata_sayaci = 0
            except Exception as e:
                hata_sayaci += 1
                if hata_sayaci == 1 or hata_sayaci % 50 == 0:
                    print(f"⚠️ Hata ({hata_sayaci}): {e}")
                if hata_sayaci >= MAX_HATA:
                    print("⏸️ Çok fazla hata, bağlantı bekleniyor...")
                    bagli = False
                    break

            await asyncio.sleep(SANIYE)

    calisiyor = False
    print("🏁 KAOS döngüsü durdu.")



if __name__ == "__main__":
    loop = asyncio.new_event_loop()
    asyncio.set_event_loop(loop)
    main_loop = loop

    threading.Thread(
        target=terminal_dinleyici,
        daemon=True
    ).start()

    try:
        app.start("0.0.0.0", 6464)
    except KeyboardInterrupt:
        print("🛑 Kapatılıyor...")
        calisiyor = False
    finally:
        asyncio.set_event_loop(None)
        loop.close()
PY

echo ""
echo "================================"
echo " KURULUM TAMAMLANDI"
echo "================================"
echo "Başlatmak için:"
echo "python main.py"
