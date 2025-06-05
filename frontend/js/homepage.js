$(document).ready(function () {
  $(".carousel").slick({
    slidesToShow: 3, // padrão para desktop
    dots: true,
    centerMode: true,
    responsive: [
      {
        breakpoint: 768, // aplica abaixo de 768px
        settings: {
          slidesToShow: 1,
          centerMode: true,
        },
      },
    ],
  });
});
