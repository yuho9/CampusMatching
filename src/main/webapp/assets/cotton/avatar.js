// 같은 계정에는 방문할 때마다 동일한 그림을 표시한다.
(() => {
  const motifs = ['flower','tree','book','bow','spool','pencil','plane','heart','cotton','star'];
  document.querySelectorAll('img[data-cm-user]').forEach(img => {
    const { cmUser, cmRoot, cmPhoto } = img.dataset;
    let seed = 2166136261;
    for (const ch of 'campus/' + cmUser) seed = Math.imul(seed ^ ch.charCodeAt(0),16777619);
    const index = (seed >>> 0) % motifs.length;
    const fallback = cmRoot + '/assets/cotton/' + motifs[index] + '.png';
    img.dataset.cmDefault = fallback;
    if (img.hasAttribute('data-cm-original')) {
      const useDefault = () => { img.src = fallback; };
      if (img.complete && !img.naturalWidth) useDefault();
      else if (!img.complete) img.addEventListener('error', useDefault, { once: true });
      return;
    }
    img.src = fallback;
    if (!cmPhoto || !cmPhoto.startsWith('/') || cmPhoto.startsWith('//')) return;
    const photo = new Image();
    photo.onload = () => {
      img.classList.add('has-photo');
      img.src = photo.src;
    };
    photo.src = cmRoot + cmPhoto;
  });
})();
