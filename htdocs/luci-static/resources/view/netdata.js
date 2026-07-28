'use strict';
'require view';

return view.extend({
	render: function() {
		return E('div', { 'class': 'cbi-map' }, [
			E('iframe', {
				'id': 'netdata',
				'src': window.location.protocol + '//' + window.location.hostname + ':19999',
				'style': 'width: 100%; min-height: 1325px; border: none; border-radius: .375rem; box-shadow: rgba(0, 0, 0, 0.75) 0px 0px 15px -5px;'
			})
		]);
	},

	handleSaveApply: null,
	handleSave: null,
	handleReset: null
});
