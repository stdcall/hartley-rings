// The publication page (iv), as printed: lines flush right at the right
// margin, broken as printed; baselines in pt from the top of the text
// block.
#let line-at(y, body) = place(top + right, dy: y, text(
  top-edge: "baseline",
  bottom-edge: "baseline",
  hyphenate: false,
  body,
))

#page(header: none, footer: none, {
  for (y, line) in (
    (70.2pt, [First published 1970]),
    (84.4pt, [Reprinted 1974, 1976, 1980, 1983]),
    (105.3pt, [© B. Hartley, T. O. Hawkes, 1970]),
    (120.1pt, [Printed in Great Britain at the]),
    (132.1pt, [University Press, Cambridge]),
    (151.1pt, [#text(tracking: 1pt)[ISBN] 0 412 09810 5]),
  ) { line-at(y, line) }
  for (i, line) in (
    [This paperback edition is sold subject to the],
    [condition that it shall not, by way of trade or],
    [otherwise, be lent, resold, hired out or],
    [otherwise circulated without the publisher’s],
    [prior consent in any form of binding or cover],
    [other than that in which it is published and],
    [without a similar condition including this],
    [condition being imposed on the subsequent purchaser.],
  ).enumerate() { line-at(177.3pt + i * 12pt, line) }
  for (i, line) in (
    [All rights reserved. No part of this book],
    [may be reprinted, or reproduced or utilized in],
    [any form or by any electronic, mechanical or],
    [other means, now known or hereafter invented,],
    [including photocopying and recording, or in],
    [any information storage and retrieval system],
    [without permission in writing from the],
    [Publisher.],
  ).enumerate() { line-at(285.1pt + i * 12pt, line) }
})
