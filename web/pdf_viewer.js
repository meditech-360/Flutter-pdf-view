let pdfDoc = null;
let currentPage = 1;
let scale = 1.2;

window.loadPdfJs = async function (url) {
  pdfDoc = await pdfjsLib.getDocument(url).promise;
  currentPage = 1;
  renderPage(currentPage);
};

async function renderPage(pageNum) {
  const page = await pdfDoc.getPage(pageNum);
  const viewport = page.getViewport({ scale });

  const canvas = document.getElementById("pdfCanvas");
  const ctx = canvas.getContext("2d");

  canvas.width = viewport.width;
  canvas.height = viewport.height;

  await page.render({
    canvasContext: ctx,
    viewport: viewport,
  }).promise;
}

window.nextPage = function () {
  if (currentPage < pdfDoc.numPages) {
    currentPage++;
    renderPage(currentPage);
  }
};

window.prevPage = function () {
  if (currentPage > 1) {
    currentPage--;
    renderPage(currentPage);
  }
};

window.zoomIn = function () {
  scale += 0.2;
  renderPage(currentPage);
};

window.zoomOut = function () {
  scale = Math.max(scale - 0.2, 0.5);
  renderPage(currentPage);
};
