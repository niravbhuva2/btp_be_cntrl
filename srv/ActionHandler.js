const cds = require("@sap/cds");

module.exports.MarkAsobsolete = async (req) => {
  var AssesmentsId = req.params[0].ID;
  var sReasonComment = req.data.Reason;

  const tx = cds.tx(req);

  const sQuery = "CALL ST_MARK_AS_OBSOLETE(IN_ASID => ?,IN_REASONCOMMENT => ?)";

  const procedure_call = await tx.run(sQuery, [AssesmentsId, sReasonComment]);
};
