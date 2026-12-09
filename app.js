const q=new URLSearchParams(location.search),scenes=[...document.querySelectorAll('.scene')],hdr=document.getElementById('hdr');
const N=scenes.length,reduce=matchMedia('(prefers-reduced-motion: reduce)').matches||q.get('reducedMotion');
let mx=0,my=0;
addEventListener('pointermove',e=>{if(e.pointerType==='mouse'&&!reduce){mx=e.clientX/innerWidth-.5;my=e.clientY/innerHeight-.5;render()}});
function prog(){return q.has('p')?+q.get('p'):scrollY/Math.max(1,document.documentElement.scrollHeight-innerHeight)}
function render(){const p=prog(),t=p*(N-1),vh=innerHeight;
 hdr.classList.toggle('on',p>0.01);hdr.inert=p<=0.01;
 scenes.forEach((s,i)=>{const d=t-i,vis=d>-1&&d<1;s.style.visibility=vis?'visible':'hidden';if(!vis)return;
  const out=Math.max(0,d),inn=Math.min(0,d);
  s.style.opacity=d<0?String(Math.min(1,(1+d)*3)):'1';
  s.querySelector('.stack').style.transform=`translate(-50%,-50%) scale(${1+out*.06})`;
  s.querySelectorAll('.stack .mid').forEach(e=>e.style.transform=`translate(${-mx*20}px,${-out*vh*.5+inn*vh*.3}px)`);
  s.querySelectorAll('.stack .near').forEach(e=>e.style.transform=`translate(${-mx*40}px,${-out*vh*1.1+inn*vh*.6}px)`);
  s.querySelectorAll('.stack .cover,.copy').forEach(e=>{const base=e.classList.contains('c0')||e.classList.contains('c4')||e.classList.contains('c6')?'translateX(-50%) ':'';e.style.transform=base+`translateY(${-out*vh*.25}px)`});});}
addEventListener('scroll',render,{passive:true});addEventListener('resize',render);render();
document.querySelectorAll('[data-open]').forEach(b=>b.onclick=()=>document.getElementById(b.dataset.open).showModal());
document.getElementById('brand').onclick=e=>{e.preventDefault();scrollTo({top:0,behavior:'smooth'})};
if(q.get('screenshot')){document.body.id='screenshot-ready'}
