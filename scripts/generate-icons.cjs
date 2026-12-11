const fs = require('fs');
const path = require('path');
const sharp = require('sharp');
const source = path.join(__dirname, '..', 'assets', 'icon.svg');
const root = path.join(__dirname, '..', 'android', 'app', 'src', 'main', 'res');
const sizes = [
  ['mipmap-mdpi',48],['mipmap-hdpi',72],['mipmap-xhdpi',96],
  ['mipmap-xxhdpi',144],['mipmap-xxxhdpi',192]
];
(async()=>{
  for(const [folder,size] of sizes){
    const dir=path.join(root,folder); fs.mkdirSync(dir,{recursive:true});
    const png=await sharp(source).resize(size,size).png().toBuffer();
    fs.writeFileSync(path.join(dir,'ic_launcher.png'),png);
    fs.writeFileSync(path.join(dir,'ic_launcher_round.png'),png);
  }
  const adaptive=path.join(root,'mipmap-anydpi-v26');
  fs.mkdirSync(adaptive,{recursive:true});
  const foreground=path.join(root,'drawable');
  fs.mkdirSync(foreground,{recursive:true});
  await sharp(source).resize(432,432).png().toFile(path.join(foreground,'ic_launcher_foreground.png'));
  fs.writeFileSync(path.join(adaptive,'ic_launcher.xml'),
    '<?xml version="1.0" encoding="utf-8"?>\n<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android"><background android:drawable="@color/ic_launcher_background"/><foreground android:drawable="@drawable/ic_launcher_foreground"/></adaptive-icon>');
  fs.writeFileSync(path.join(adaptive,'ic_launcher_round.xml'),
    '<?xml version="1.0" encoding="utf-8"?>\n<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android"><background android:drawable="@color/ic_launcher_background"/><foreground android:drawable="@drawable/ic_launcher_foreground"/></adaptive-icon>');
  const values=path.join(root,'values');fs.mkdirSync(values,{recursive:true});
  fs.writeFileSync(path.join(values,'ic_launcher_background.xml'),
    '<?xml version="1.0" encoding="utf-8"?>\n<resources><color name="ic_launcher_background">#10283B</color></resources>');
  console.log('Launcher icons generated.');
})().catch(e=>{console.error(e);process.exit(1);});
