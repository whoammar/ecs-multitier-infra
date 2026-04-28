import http from 'k6/http';
import { check, sleep } from 'k6';

export const options = {
  vus: 800, // virtual users
  duration: '120s', // test duration
};

export default function () {
  const res = http.get('http://my-ecs-alb-2106615135.eu-north-1.elb.amazonaws.com/');

  check(res, {
    'status is 200': (r) => r.status === 200,
  });

  sleep(1);
}