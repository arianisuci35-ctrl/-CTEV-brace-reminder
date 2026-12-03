self.addEventListener('install', event => {
  self.skipWaiting();
});

self.addEventListener('activate', event => {
  event.waitUntil(self.clients.claim());
});

// Menerima notifikasi dari server
self.addEventListener('push', event => {
  let data = {};

  try {
    data = event.data ? event.data.json() : {};
  } catch (error) {
    data = {
      title: 'CTEV Brace Reminder',
      body: event.data ? event.data.text() : 'Waktunya memeriksa jadwal brace.'
    };
  }

  const title = data.title || 'CTEV Brace Reminder';

  const options = {
    body: data.body || 'Waktunya memeriksa jadwal brace.',
    icon: '/icon-192.png',
    badge: '/icon-192.png',
    tag: data.tag || 'ctev-reminder',
    data: {
      url: data.url || '/'
    }
  };

  event.waitUntil(
    self.registration.showNotification(title, options)
  );
});

// Ketika notifikasi ditekan
self.addEventListener('notificationclick', event => {
  event.notification.close();

  const target = new URL(
    event.notification.data?.url || '/',
    self.location.origin
  ).href;

  event.waitUntil(
    self.clients.matchAll({
      type: 'window',
      includeUncontrolled: true
    }).then(windowClients => {
      for (const client of windowClients) {
        if (client.url.startsWith(self.location.origin)) {
          return client.focus();
        }
      }

      return self.clients.openWindow(target);
    })
  );
});
