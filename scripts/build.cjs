const fs = require('fs');
const path = require('path');
const root = path.resolve(__dirname, '..');
const dist = path.join(root, 'dist');
fs.rmSync(dist, {recursive:true, force:true});
fs.cpSync(path.join(root, 'src'), dist, {recursive:true});
const languages=['en','de','nl','fr'];
const pages=['plans','resellers','panel','devices','guides','faq','blog','about','contact','privacy','refund','dmca'];
const articles=['getting-started','reseller-credits','netherlands-setup','smart-tv-setup','choosing-a-plan','streaming-troubleshooting'];
const urls=[];
for(const language of languages){
  for(const page of ['',...pages,...articles.map(a=>'blog/'+a)]){
    const dir=path.join(dist,language,page);fs.mkdirSync(dir,{recursive:true});
    fs.copyFileSync(path.join(dist,'template.html'),path.join(dir,'index.html'));
    urls.push(`https://diamondiptvs.net/${language}/${page?`${page}/`:''}`);
  }
}
fs.writeFileSync(path.join(dist,'sitemap.xml'),`<?xml version="1.0" encoding="UTF-8"?><urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">${urls.map(url=>`<url><loc>${url}</loc></url>`).join('')}</urlset>`);
fs.rmSync(path.join(dist,'template.html'));
fs.copyFileSync(path.join(root,'site.config.js'),path.join(dist,'site.config.js'));


