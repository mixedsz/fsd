window.addEventListener('message', (event) => {
  if (event.data.action === 'showAuction') {
    showAuction(event.data.avatar, event.data.name, event.data.price);
  }else if (event.data.action === 'hideAuction') {
    $('.right-container').fadeOut(500)
    $('.right-container').animate({ right: '-30vw'}, 500);
  }else if (event.data.action === 'showBet') {
    console.log('a')
    $('.center-notify').fadeIn(500)
    $('.center-notify').html('<div class="center">' + event.data.amount + '</div>')
  }else if (event.data.action === 'info') {
    $('.auction-info').fadeIn(500)
    $('.auction-info').text(event.data.name + ' offered $' + event.data.price)
    setTimeout(function () {
      $('.auction-info').fadeOut(500)
    }, 4000);
  }else if (event.data.action === 'sold') {
    $('.center-notify2').fadeIn(250)
    $('.name').text(event.data.name)
    setTimeout(function () {
      $('.center-notify2').fadeOut(250)
    }, 4000);
  }
});


function showAuction(avatar, name, price) {
  $('.right-container').fadeIn(500)
  $('.right-container').animate({ right: '1vw'}, 500);
  if (avatar == false) {
    $('.avatar').fadeOut(500)
  }else if (avatar == true) {
      const initials = name
    .split(' ')
    .map(name => name[0])
    .join('');

    $('.avatar').fadeIn(500)
    $('.avatar').text(initials)
  }

  $('.name').text(name)
  $('.offer-p').text(price)
}